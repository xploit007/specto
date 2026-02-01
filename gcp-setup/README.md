# GCP Cloud Storage + Gemini API Setup

## How Spectacles Video Upload Works

**The Reality:**
- Spectacles saves videos to `persistentStorageSystem` (internal storage)
- Videos sync to your phone via Snapchat app
- Your phone can then upload to cloud storage
- Gemini API processes the uploaded video

**Why we can't upload directly from Spectacles:**
- `fetch` API doesn't exist on Spectacles
- `RemoteServiceHttpRequest.PUT` doesn't work for file uploads
- Only `RemoteServiceHttpRequest.GET/POST` works (for notifications only)

## Solution: Phone → GCP → Gemini Pipeline

```
Spectacles → Phone (Snapchat sync) → GCP Storage → Gemini API → Processed Video
```

---

## Step 1: Create GCP Storage Bucket

```bash
# Install Google Cloud SDK first
# https://cloud.google.com/sdk/docs/install

# Login to GCP
gcloud auth login

# Set your project
gcloud config set project YOUR_PROJECT_ID

# Create bucket for Spectacles videos
gsutil mb -l us-central1 gs://spectacles-moments-YOUR-NAME/

# Make bucket accessible (for upload)
gsutil iam ch allUsers:objectViewer gs://spectacles-moments-YOUR-NAME/
```

---

## Step 2: Deploy Cloud Function for Auto-Processing

Create `index.js`:

```javascript
const { GoogleGenerativeAI } = require("@google/generative-ai");
const { Storage } = require("@google-cloud-storage");

const storage = new Storage();
const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);

/**
 * Cloud Function triggered when new video uploaded to GCS
 */
exports.processSpectaclesVideo = async (event, context) => {
    const file = event;
    const bucket = file.bucket;
    const filename = file.name;

    console.log(`New video uploaded: gs://${bucket}/${filename}`);

    // Download video from GCS
    const videoBuffer = await storage.bucket(bucket).file(filename).download();

    // Upload to Gemini File API
    const model = genAI.getGenerativeModel({ model: "gemini-2.0-flash-exp" });

    const uploadResult = await model.uploadFile({
        file: videoBuffer[0],
        mimeType: "video/mp4"
    });

    console.log(`Uploaded to Gemini: ${uploadResult.uri}`);

    // Analyze video with Gemini
    const result = await model.generateContent([
        uploadResult,
        `Analyze this sports moment captured from Spectacles:

        1. Identify the sport and key action
        2. Find the most exciting moment (timestamp)
        3. Suggest a 30-second highlight clip
        4. Generate a social media caption for Instagram/TikTok
        5. Describe any quality issues (blur, lighting, etc.)

        Format as JSON.`
    ]);

    const analysis = result.response.text();
    console.log("Gemini analysis:", analysis);

    // Save analysis back to GCS
    const analysisFilename = filename.replace('.mp4', '_analysis.json');
    await storage.bucket(bucket).file(analysisFilename).save(analysis);

    console.log(`Analysis saved: gs://${bucket}/${analysisFilename}`);

    return { success: true, analysis: analysisFilename };
};
```

Create `package.json`:

```json
{
  "name": "spectacles-gemini-processor",
  "version": "1.0.0",
  "dependencies": {
    "@google/generative-ai": "^0.21.0",
    "@google-cloud/storage": "^7.0.0"
  }
}
```

Deploy:

```bash
gcloud functions deploy processSpectaclesVideo \
  --runtime nodejs20 \
  --trigger-resource spectacles-moments-YOUR-NAME \
  --trigger-event google.storage.object.finalize \
  --set-env-vars GEMINI_API_KEY=your-gemini-api-key \
  --region us-central1
```

---

## Step 3: Mobile App for Auto-Upload (Python)

This runs on your phone and uploads videos when Spectacles sync.

`mobile_uploader.py`:

```python
#!/usr/bin/env python3
"""
Mobile app that watches for new Spectacles videos and uploads to GCP
Run this on your phone (Termux on Android, Pythonista on iOS)
"""

import os
import time
from google.cloud import storage
from watchdog.observers import Observer
from watchdog.events import FileSystemEventHandler

# Configure
GCS_BUCKET = "spectacles-moments-YOUR-NAME"
SNAPCHAT_FOLDER = "/storage/emulated/0/Snapchat/Spectacles"  # Android path

storage_client = storage.Client()
bucket = storage_client.bucket(GCS_BUCKET)

class SpectaclesVideoHandler(FileSystemEventHandler):
    def on_created(self, event):
        if event.is_directory:
            return

        if event.src_path.endswith('.mp4'):
            print(f"📹 New Spectacles video detected: {event.src_path}")
            self.upload_to_gcs(event.src_path)

    def upload_to_gcs(self, filepath):
        filename = os.path.basename(filepath)
        blob = bucket.blob(f"spectacles/{filename}")

        print(f"☁️  Uploading to GCS: {filename}")
        blob.upload_from_filename(filepath)

        print(f"✅ Uploaded! Processing will start automatically...")
        print(f"   URL: https://storage.googleapis.com/{GCS_BUCKET}/spectacles/{filename}")

if __name__ == "__main__":
    print("🕶️  Watching for Spectacles videos...")
    print(f"   Folder: {SNAPCHAT_FOLDER}")

    event_handler = SpectaclesVideoHandler()
    observer = Observer()
    observer.schedule(event_handler, SNAPCHAT_FOLDER, recursive=True)
    observer.start()

    try:
        while True:
            time.sleep(1)
    except KeyboardInterrupt:
        observer.stop()
    observer.join()
```

Run on phone:

```bash
# Android (Termux)
pkg install python
pip install google-cloud-storage watchdog
python mobile_uploader.py

# iOS (Pythonista)
# Copy script to Pythonista app and run
```

---

## Step 4: Configure Webhook Notification (Optional)

Update [MomentCapture.js:307](../../Assets/Scripts/MomentCapture.js#L307) to notify your endpoint:

```javascript
var WEBHOOK_URL = "https://YOUR-PROJECT.cloudfunctions.net/notifyNewMoment";
```

Create notification Cloud Function:

```bash
gcloud functions deploy notifyNewMoment \
  --runtime nodejs20 \
  --trigger-http \
  --allow-unauthenticated \
  --region us-central1
```

---

## Complete Workflow

1. **Wear Spectacles → Say "GO"**
   - Captures 60-second moment (30s before + 30s after)
   - Saves to Spectacles `persistentStorageSystem`
   - Shows countdown on Spectacles display

2. **Spectacles sync to phone**
   - Open Snapchat app
   - Spectacles videos sync to phone automatically
   - Saved to phone storage (Snapchat/Spectacles folder)

3. **Phone uploads to GCP** (automatic)
   - Mobile app detects new video
   - Uploads to GCS bucket
   - Triggers Cloud Function

4. **Gemini processes video** (automatic)
   - Cloud Function downloads video
   - Uploads to Gemini File API
   - Analyzes sports moment
   - Saves analysis as JSON

5. **Download or share**
   - Access from GCS: `https://storage.googleapis.com/spectacles-moments-YOUR-NAME/`
   - Get analysis: `sports_moment_123_analysis.json`
   - Use Gemini suggestions for editing/posting

---

## Testing Without Phone App

For quick testing, manually upload a test video:

```bash
# Upload test video
gsutil cp test_video.mp4 gs://spectacles-moments-YOUR-NAME/spectacles/

# Check if Cloud Function processed it
gsutil ls gs://spectacles-moments-YOUR-NAME/spectacles/*_analysis.json

# Download analysis
gsutil cp gs://spectacles-moments-YOUR-NAME/spectacles/test_video_analysis.json .
cat test_video_analysis.json
```

---

## Costs (GCP)

**Very affordable for personal use:**

- **Cloud Storage**: $0.020/GB/month
- **Cloud Functions**: Free tier covers 2M requests/month
- **Gemini API**: Free tier for testing, then pay-per-use
- **Egress**: $0.12/GB (downloading videos)

**Example**: 100 videos/month (10GB total) = ~$1-2/month

---

## Where Videos Are Saved

### On Spectacles:
- **Location**: `persistentStorageSystem`
- **Key**: `moment_TIMESTAMP` (e.g., `moment_14.3985507769994`)
- **Format**: Metadata JSON with frame references
- **Access**: Via Spectacles Snapchat app sync only

### On Phone (after sync):
- **Android**: `/storage/emulated/0/Snapchat/Spectacles/`
- **iOS**: Snapchat app internal storage

### On GCP (after upload):
- **Bucket**: `gs://spectacles-moments-YOUR-NAME/spectacles/`
- **Public URL**: `https://storage.googleapis.com/spectacles-moments-YOUR-NAME/spectacles/sports_moment_123.mp4`

---

## Next Steps

1. Create GCP bucket
2. Deploy Gemini processing Cloud Function
3. Set up mobile app (or manually upload for testing)
4. Test with a captured moment
5. Check analysis results

Once this works, you can build:
- Auto-highlight reel generator
- AI-powered video editing
- Instagram/TikTok auto-posting
- Real-time notifications when moments are processed
