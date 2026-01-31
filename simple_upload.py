#!/usr/bin/env python3
"""
SIMPLE SCRIPT: Upload Spectacles videos to Google Cloud + Process with Gemini

SETUP (one time):
1. pip install google-genai
2. Get Gemini API key from https://aistudio.google.com
3. Replace YOUR_API_KEY below

USAGE:
python simple_upload.py video.mp4
"""

from google import genai
import sys
import os

# ===== CONFIGURE THIS =====
GEMINI_API_KEY = "YOUR_API_KEY_HERE"  # Get from https://aistudio.google.com
# ==========================

def process_spectacles_video(video_path):
    """Upload video to Gemini and analyze"""

    if not os.path.exists(video_path):
        print(f"❌ Video not found: {video_path}")
        return

    print(f"\n🏈 Processing Spectacles video: {video_path}")
    print(f"   File size: {os.path.getsize(video_path) / 1024 / 1024:.2f} MB\n")

    # Initialize Gemini
    client = genai.Client(api_key=GEMINI_API_KEY)

    # Upload video to Gemini
    print("📤 Uploading to Gemini API...")
    video_file = client.files.upload(path=video_path)
    print(f"✅ Uploaded! File: {video_file.name}")

    # Analyze with Gemini
    print("\n🤖 Analyzing sports moment with Gemini...")

    response = client.models.generate_content(
        model='gemini-2.0-flash-exp',
        contents=[
            video_file,
            """Analyze this sports moment captured on Spectacles:

1. What sport is being played?
2. What is the key action or play that happened?
3. When does the key moment occur (timestamp)?
4. Who are the main subjects (players, referee, etc.)?
5. What would make a good highlight clip?
6. Suggest 3 timestamps for shareable clips

Provide a detailed analysis."""
        ]
    )

    print(f"\n{'='*70}")
    print("🎯 GEMINI ANALYSIS:")
    print(f"{'='*70}\n")
    print(response.text)
    print(f"\n{'='*70}\n")

    # Save analysis
    analysis_file = video_path.replace('.mp4', '_gemini_analysis.txt')
    with open(analysis_file, 'w', encoding='utf-8') as f:
        f.write(response.text)

    print(f"💾 Analysis saved to: {analysis_file}")

    return response.text

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python simple_upload.py video.mp4")
        print("\nExample:")
        print("  python simple_upload.py sports_moment.mp4")
        sys.exit(1)

    video_path = sys.argv[1]
    process_spectacles_video(video_path)
