#!/usr/bin/env python3
"""
Companion script to upload Spectacles moments to cloud for Gemini processing
Run this on your phone/computer after exporting from Spectacles app
"""

import os
import sys
from pathlib import Path
from google.cloud import storage
from google import genai

# Configuration
CLOUD_STORAGE_BUCKET = "your-bucket-name"
GEMINI_API_KEY = "your-gemini-api-key"

def upload_to_cloud_storage(video_path, bucket_name):
    """Upload video to Google Cloud Storage"""
    storage_client = storage.Client()
    bucket = storage_client.bucket(bucket_name)

    blob_name = f"spectacles-moments/{Path(video_path).name}"
    blob = bucket.blob(blob_name)

    print(f"📤 Uploading {video_path} to gs://{bucket_name}/{blob_name}")
    blob.upload_from_filename(video_path)

    # Make public or get signed URL
    url = blob.public_url
    print(f"✅ Uploaded! URL: {url}")
    return url

def analyze_with_gemini(video_path):
    """Analyze sports moment with Gemini API"""
    client = genai.Client(api_key=GEMINI_API_KEY)

    print(f"🤖 Uploading to Gemini API...")
    video_file = client.files.upload(path=video_path)

    print(f"🔍 Analyzing sports moment...")
    response = client.models.generate_content(
        model='gemini-2.0-flash-exp',
        contents=[
            video_file,
            """Analyze this sports moment captured on Spectacles:
            1. What sport is being played?
            2. What key action or play happened?
            3. Identify any significant events (goal, touchdown, etc.)
            4. Describe the timing and context
            5. Suggest highlights to extract

            Provide a detailed analysis suitable for creating shareable clips."""
        ]
    )

    print(f"\n{'='*60}")
    print(f"🎯 GEMINI ANALYSIS:")
    print(f"{'='*60}")
    print(response.text)
    print(f"{'='*60}\n")

    return response.text

def process_moment(video_path):
    """Complete workflow: upload and analyze"""
    if not os.path.exists(video_path):
        print(f"❌ File not found: {video_path}")
        return

    print(f"\n🏈 Processing Spectacles moment: {video_path}")
    print(f"   File size: {os.path.getsize(video_path) / 1024 / 1024:.2f} MB\n")

    # Upload to cloud storage
    cloud_url = upload_to_cloud_storage(video_path, CLOUD_STORAGE_BUCKET)

    # Analyze with Gemini
    analysis = analyze_with_gemini(video_path)

    # Save analysis
    analysis_file = video_path.replace('.mp4', '_analysis.txt')
    with open(analysis_file, 'w') as f:
        f.write(analysis)
    print(f"💾 Analysis saved to: {analysis_file}")

    return {
        'video_url': cloud_url,
        'analysis': analysis,
        'analysis_file': analysis_file
    }

def watch_folder(folder_path):
    """Watch Spectacles export folder for new videos"""
    print(f"👀 Watching folder: {folder_path}")
    print(f"   Waiting for new Spectacles moments...")

    # This is a simple version - you could use watchdog library for real-time watching
    processed = set()

    import time
    while True:
        for video_file in Path(folder_path).glob("sports_moment_*.mp4"):
            if video_file.name not in processed:
                print(f"\n📹 New moment detected: {video_file.name}")
                process_moment(str(video_file))
                processed.add(video_file.name)

        time.sleep(5)  # Check every 5 seconds

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage:")
        print("  python upload_spectacles_moments.py <video_file.mp4>")
        print("  python upload_spectacles_moments.py --watch <folder>")
        sys.exit(1)

    if sys.argv[1] == "--watch":
        folder = sys.argv[2] if len(sys.argv) > 2 else "."
        watch_folder(folder)
    else:
        video_path = sys.argv[1]
        process_moment(video_path)
