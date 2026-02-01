# Quick Start: Spectacles → GCP → Gemini

## Current Status

✅ **Working:** Capture 60-second moments on Spectacles
✅ **Saved:** Videos saved to Spectacles `persistentStorageSystem`
⚠️ **Next:** Upload to cloud for Gemini processing

---

## What You Have Now

Your Spectacles lens captures 60-second moments (30s before + 30s after saying "GO").

From your console log:
```
[Scripts/MomentCapture.js:273] ✅ Moment metadata saved to persistent storage
[Scripts/MomentCapture.js:274]    📁 Storage Key: moment_14.3985507769994
[Scripts/MomentCapture.js:275]    📁 Location: Spectacles internal storage
[Scripts/MomentCapture.js:276]    📁 File: sports_moment_1769904873130.mp4
[Scripts/MomentCapture.js:132] ✅ Moment saved: 423 frames (60 seconds)
```

**Videos are saved on your Spectacles!**

---

## Option 1: Manual Upload (Easiest to Start)

### Step 1: Get video from Spectacles to phone
1. Open Snapchat app on phone
2. Connect to Spectacles
3. Videos sync automatically to phone
4. Find in: `Snapchat → Memories → Spectacles`

### Step 2: Upload to GCP manually
```bash
# Install Google Cloud SDK
# https://cloud.google.com/sdk/docs/install

# Login
gcloud auth login

# Create bucket
gsutil mb -l us-central1 gs://spectacles-moments-YOUR-NAME/

# Upload video from phone
# (Transfer to computer first, or use gcloud on phone)
gsutil cp sports_moment_*.mp4 gs://spectacles-moments-YOUR-NAME/spectacles/
```

### Step 3: Process with Gemini
Deploy the Cloud Function (one-time setup):
```bash
cd gcp-setup/cloud-function

# Edit deploy.sh with your settings
nano deploy.sh

# Deploy
chmod +x deploy.sh
./deploy.sh
```

Now videos uploaded to your bucket auto-process with Gemini!

---

## Option 2: Automated Phone Upload (Recommended)

### One-Time Setup

1. **Create GCP bucket** (if not done):
```bash
gsutil mb -l us-central1 gs://spectacles-moments-YOUR-NAME/
```

2. **Deploy Cloud Function** (if not done):
```bash
cd gcp-setup/cloud-function
./deploy.sh
```

3. **Install mobile uploader on phone**:

**Android (Termux):**
```bash
# Install Termux from F-Droid or Play Store
pkg install python
pip install google-cloud-storage watchdog

# Copy script to phone
# Edit WATCH_FOLDERS path in spectacles_uploader.py

python spectacles_uploader.py
```

**iOS (Pythonista):**
```bash
# Install Pythonista app
# Copy spectacles_uploader.py to Pythonista
# Run in Pythonista
```

### How It Works
```
1. Say "GO" on Spectacles
   → Captures 60 seconds
   → Saves to Spectacles

2. Open Snapchat app on phone
   → Videos sync automatically

3. Mobile uploader detects new video
   → Uploads to GCP automatically

4. Cloud Function processes
   → Gemini analyzes video
   → Saves analysis as JSON
```

---

## Accessing Results

### View uploaded videos:
```bash
gsutil ls gs://spectacles-moments-YOUR-NAME/spectacles/
```

### Download analysis:
```bash
# List analyses
gsutil ls gs://spectacles-moments-YOUR-NAME/spectacles/*_analysis.json

# Download
gsutil cp gs://spectacles-moments-YOUR-NAME/spectacles/sports_moment_123_analysis.json .

# View
cat sports_moment_123_analysis.json
```

### Or access via browser:
```
https://storage.googleapis.com/spectacles-moments-YOUR-NAME/spectacles/sports_moment_123.mp4
https://storage.googleapis.com/spectacles-moments-YOUR-NAME/spectacles/sports_moment_123_analysis.json
```

---

## What Gemini Tells You

The analysis JSON includes:
- **Sport**: What sport was captured
- **Key Action**: What happened (e.g., "3-point shot")
- **Best Moment**: Timestamp of most exciting part
- **Highlight Clip**: Suggested 30s clip timestamps
- **Quality Issues**: Any problems to fix
- **Social Caption**: Ready-to-post Instagram caption
- **Hashtags**: Relevant hashtags for posting

---

## Costs

**GCP Free Tier** (enough for testing):
- Cloud Storage: 5GB free
- Cloud Functions: 2M requests/month free
- Gemini API: Free tier for testing

**After free tier** (~100 videos/month):
- Storage: ~$0.20/month
- Functions: ~$0.50/month
- Gemini: ~$1.00/month
- **Total**: ~$2/month

---

## Next Steps

1. ✅ Spectacles capture working
2. ⏭️ Create GCP bucket
3. ⏭️ Deploy Cloud Function
4. ⏭️ Test manual upload
5. ⏭️ Set up mobile auto-uploader
6. ⏭️ Build highlight reel generator
7. ⏭️ Auto-post to Instagram/TikTok

---

## Need Help?

**Spectacles not saving videos?**
- Check console logs for errors
- Make sure you said "GO" after 30 seconds of recording

**Can't find videos on phone?**
- Open Snapchat app
- Go to Memories → Spectacles
- Make sure Spectacles are connected

**Cloud Function not processing?**
- Check logs: `gcloud functions logs read processSpectaclesVideo`
- Verify GEMINI_API_KEY is set
- Test with: `gsutil cp test.mp4 gs://your-bucket/spectacles/`

**Mobile uploader not working?**
- Check folder path in spectacles_uploader.py
- Make sure GCS credentials are configured
- Run with: `python spectacles_uploader.py` to see errors
