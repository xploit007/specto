#!/usr/bin/env python3
"""
Spectacles Video Auto-Uploader for Mobile

This script runs on your phone (Android/iOS) and automatically uploads
Spectacles videos to Google Cloud Storage when they sync from Spectacles.

Installation:
    Android (Termux):
        pkg install python
        pip install google-cloud-storage watchdog

    iOS (Pythonista):
        Install Pythonista app
        pip install google-cloud-storage watchdog

Usage:
    python spectacles_uploader.py
"""

import os
import time
import json
from datetime import datetime
from google.cloud import storage
from watchdog.observers import Observer
from watchdog.events import FileSystemEventHandler

# ========== CONFIGURATION ==========
GCS_BUCKET = "spectacles-moments-your-name"  # Change this!
GCS_FOLDER = "spectacles"

# Snapchat folders (adjust for your device)
WATCH_FOLDERS = [
    "/storage/emulated/0/Snapchat/Spectacles",  # Android
    "/storage/emulated/0/DCIM/Snapchat",        # Android alternative
    "~/Documents/Snapchat/Spectacles",          # iOS (Pythonista)
]

# File patterns to upload
VIDEO_EXTENSIONS = ['.mp4', '.mov']

# ===================================

# Initialize GCS client
storage_client = storage.Client()
bucket = storage_client.bucket(GCS_BUCKET)

class SpectaclesVideoHandler(FileSystemEventHandler):
    """Watches for new Spectacles videos and uploads them"""

    def on_created(self, event):
        if event.is_directory:
            return

        filepath = event.src_path
        _, ext = os.path.splitext(filepath)

        if ext.lower() in VIDEO_EXTENSIONS:
            print(f"\n📹 New Spectacles video detected!")
            print(f"   File: {filepath}")

            # Wait a moment for file to finish writing
            time.sleep(2)

            self.upload_to_gcs(filepath)

    def on_modified(self, event):
        # Some systems trigger modified instead of created
        self.on_created(event)

    def upload_to_gcs(self, filepath):
        """Upload video to Google Cloud Storage"""
        try:
            filename = os.path.basename(filepath)
            filesize = os.path.getsize(filepath)

            print(f"☁️  Uploading to GCS...")
            print(f"   Size: {filesize / 1024 / 1024:.1f} MB")

            # Upload to GCS
            blob_name = f"{GCS_FOLDER}/{filename}"
            blob = bucket.blob(blob_name)

            # Set metadata
            blob.metadata = {
                'source': 'spectacles',
                'upload_time': datetime.now().isoformat(),
                'original_path': filepath
            }

            # Upload
            blob.upload_from_filename(filepath)

            public_url = f"https://storage.googleapis.com/{GCS_BUCKET}/{blob_name}"

            print(f"✅ Upload complete!")
            print(f"   URL: {public_url}")
            print(f"   🤖 Gemini will process this automatically...")

            # Log upload
            self.log_upload(filename, public_url, filesize)

        except Exception as e:
            print(f"❌ Upload failed: {e}")

    def log_upload(self, filename, url, size):
        """Save upload log locally"""
        log_file = "spectacles_uploads.json"

        if os.path.exists(log_file):
            with open(log_file, 'r') as f:
                uploads = json.load(f)
        else:
            uploads = []

        uploads.append({
            'filename': filename,
            'url': url,
            'size': size,
            'timestamp': datetime.now().isoformat()
        })

        with open(log_file, 'w') as f:
            json.dump(uploads, f, indent=2)

def find_watch_folder():
    """Find the Snapchat Spectacles folder on this device"""
    for folder in WATCH_FOLDERS:
        expanded = os.path.expanduser(folder)
        if os.path.exists(expanded):
            return expanded

    print("❌ Snapchat Spectacles folder not found!")
    print(f"   Checked: {WATCH_FOLDERS}")
    print("")
    print("Please configure the correct path in WATCH_FOLDERS")
    return None

def main():
    print("=" * 60)
    print("🕶️  SPECTACLES VIDEO AUTO-UPLOADER")
    print("=" * 60)
    print("")
    print(f"GCS Bucket: {GCS_BUCKET}")
    print(f"GCS Folder: {GCS_FOLDER}")
    print("")

    # Find Snapchat folder
    watch_folder = find_watch_folder()
    if not watch_folder:
        return

    print(f"📁 Watching folder: {watch_folder}")
    print("")
    print("✅ Auto-uploader started!")
    print("   Waiting for new Spectacles videos...")
    print("   Press Ctrl+C to stop")
    print("")

    # Set up file watcher
    event_handler = SpectaclesVideoHandler()
    observer = Observer()
    observer.schedule(event_handler, watch_folder, recursive=True)
    observer.start()

    try:
        while True:
            time.sleep(1)
    except KeyboardInterrupt:
        print("\n⏹  Stopping auto-uploader...")
        observer.stop()

    observer.join()
    print("👋 Goodbye!")

if __name__ == "__main__":
    main()
