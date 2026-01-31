"""
MOBILE APP: Auto-upload Spectacles videos to cloud
This runs on YOUR PHONE in the background
No laptop needed at the game!

When Spectacles sync a video → App detects it → Uploads to cloud → Gemini processes it
"""

# This would be a proper iOS/Android app, but here's the backend API

from flask import Flask, request, jsonify
from google.cloud import storage
from google import genai
import os
import json
from datetime import datetime

app = Flask(__name__)

# Configuration
CLOUD_STORAGE_BUCKET = os.environ.get('GCS_BUCKET', 'spectacles-moments')
GEMINI_API_KEY = os.environ.get('GEMINI_API_KEY')
gemini_client = genai.Client(api_key=GEMINI_API_KEY)
storage_client = storage.Client()

@app.route('/upload-spectacles-video', methods=['POST'])
def upload_video():
    """
    Mobile app calls this endpoint when Spectacles video is detected
    Uploads to cloud and triggers Gemini processing
    """

    # Get video from phone
    if 'video' not in request.files:
        return jsonify({'error': 'No video file'}), 400

    video_file = request.files['video']
    timestamp = datetime.now().isoformat()

    print(f"📹 Received Spectacles video from phone")

    # Upload to Google Cloud Storage
    bucket = storage_client.bucket(CLOUD_STORAGE_BUCKET)
    blob_name = f"spectacles/{timestamp}_{video_file.filename}"
    blob = bucket.blob(blob_name)

    print(f"☁️  Uploading to GCS: {blob_name}")
    blob.upload_from_file(video_file)

    # Make public or get signed URL
    blob.make_public()
    video_url = blob.public_url

    print(f"✅ Uploaded! URL: {video_url}")

    # Process with Gemini API
    print(f"🤖 Analyzing with Gemini...")

    # Save temp file for Gemini upload
    temp_path = f"/tmp/{video_file.filename}"
    video_file.seek(0)
    video_file.save(temp_path)

    # Upload to Gemini
    gemini_file = gemini_client.files.upload(path=temp_path)

    # Analyze
    response = gemini_client.models.generate_content(
        model='gemini-2.0-flash-exp',
        contents=[
            gemini_file,
            """Analyze this sports moment from Spectacles:
            1. Sport and key action
            2. Best moment timestamp
            3. 30-second highlight clip suggestion
            4. Social media caption (Instagram/TikTok style)

            Keep response concise for mobile display."""
        ]
    )

    analysis = response.text

    print(f"✅ Gemini analysis complete")

    # Clean up
    os.remove(temp_path)

    # Return to phone app
    return jsonify({
        'success': True,
        'video_url': video_url,
        'analysis': analysis,
        'timestamp': timestamp
    })

@app.route('/health', methods=['GET'])
def health():
    return jsonify({'status': 'ok'})

if __name__ == '__main__':
    # Deploy this to Google Cloud Run or similar
    # It will auto-scale and only cost when processing videos
    port = int(os.environ.get('PORT', 8080))
    app.run(host='0.0.0.0', port=port)
