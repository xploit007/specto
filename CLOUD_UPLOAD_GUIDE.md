# Cloud Upload Guide for Spectacles Video Moments

## Current Storage Situation

### What's Happening Now:
- ✅ **Frames Captured**: Real camera texture frames are being captured (e.g., 181 frames)
- ✅ **Metadata Saved**: Moment information saved to Spectacles internal storage
- ❌ **Video File**: NOT created - frames exist in memory but not encoded to MP4
- ❌ **Cloud Upload**: Not configured yet (needs your endpoint)

### Where Are Videos Stored?
**Currently: Spectacles Device Only**
- **Location**: `persistentStorageSystem` (Spectacles internal storage)
- **Format**: Metadata JSON (timestamp, frame count, duration)
- **Frames**: Stored as texture objects in device memory
- **Access**: Not directly accessible - need to configure cloud upload

## How to Enable Cloud Upload

### Step 1: Set Up Cloud Storage

You need a server endpoint that can receive video data. Options:

#### Option A: Google Cloud Function (Recommended for Gemini API)

1. Create a Google Cloud Function:
```javascript
// index.js
exports.uploadMoment = async (req, res) => {
  const { timestamp, frameCount, duration, frames } = req.body;

  // Store in Cloud Storage
  const bucket = storage.bucket('your-bucket-name');
  const file = bucket.file(`moments/moment_${timestamp}.json`);

  await file.save(JSON.stringify(req.body));

  // Trigger Gemini API processing
  await processWithGemini(req.body);

  res.json({ success: true, url: file.publicUrl() });
};
```

2. Deploy:
```bash
gcloud functions deploy uploadMoment \
  --runtime nodejs20 \
  --trigger-http \
  --allow-unauthenticated
```

3. Get your endpoint URL (will look like):
```
https://us-central1-YOUR-PROJECT.cloudfunctions.net/uploadMoment
```

#### Option B: Simple Webhook Server

Use a service like:
- **Webhook.site** (testing only - temporary)
- **Zapier** (no-code integration with Google Drive, etc.)
- **n8n** (self-hosted workflow automation)

#### Option C: Custom Server

```javascript
// Express.js example
app.post('/upload-moment', async (req, res) => {
  const momentData = req.body;

  // Save to your database
  await db.moments.insert(momentData);

  // Process with Gemini API
  const geminiResult = await analyzeWithGemini(momentData);

  res.json({ success: true, analysis: geminiResult });
});
```

### Step 2: Configure Upload Endpoint

Edit `Assets/Scripts/CloudUpload.js`:

```javascript
// Line 7 - Replace with your actual endpoint
var UPLOAD_ENDPOINT = "https://YOUR-CLOUD-FUNCTION-URL/upload";
```

### Step 3: (Optional) Test Upload

Add to `Assets/Scripts/main.js`:

```javascript
// At the end of file
global.testCloudUpload = function() {
    CloudUpload.setUploadEndpoint("https://webhook.site/YOUR-UNIQUE-URL");

    var testData = {
        timestamp: Date.now(),
        frameCount: 10,
        duration: 60
    };

    CloudUpload.uploadMoment(testData,
        function(response) { global.print("✅ Test upload success!"); },
        function(error) { global.print("❌ Test upload failed: " + error); }
    );
};
```

Then in Lens Studio console:
```javascript
global.testCloudUpload()
```

## How to Process with Gemini API

### Once Videos Are in Cloud Storage:

1. **Extract Frames to Images**:
```python
# Python script to convert frames to images for Gemini
import json
import base64
from google.cloud import storage
from google import genai

# Get moment data from Cloud Storage
moment_data = get_moment_from_storage(moment_id)

# Process with Gemini Vision
client = genai.Client(api_key="YOUR_API_KEY")

response = client.models.generate_content(
    model='gemini-2.0-flash-exp',
    contents=[
        "Analyze this sports moment and identify the key action:",
        # Add frame data here
    ]
)

print(response.text)
```

2. **Gemini API Analysis**:
   - Identify sports actions (goal, touchdown, dunk, etc.)
   - Detect player positions
   - Generate highlights summary
   - Add auto-captions
   - Create shareable clips

## Current Limitations

### What Works:
✅ Voice command capture (say: YES, GO, STOP, UP, RIGHT, ON)
✅ 60-second capture (30s before + 30s after)
✅ Real Spectacles camera frame capture
✅ Metadata storage on device
✅ Countdown display (now fixed to show both digits)

### What Needs Work:
❌ Video encoding (frames → MP4)
❌ Cloud upload endpoint configuration
❌ Direct file access from Spectacles
❌ Gemini API integration

## Recommended Setup for Gemini Processing

```
Spectacles → Cloud Storage → Gemini API → Results

1. Spectacles captures moment (✅ working)
2. Upload to Cloud Storage (⚠️ needs configuration)
3. Trigger Cloud Function
4. Process frames with Gemini Vision API
5. Return analysis/highlights
6. Optionally: Generate shareable video
```

## Alternative: Manual Export

If cloud upload is too complex, you can:

1. **Spectacles App → Export**:
   - Open Spectacles companion app
   - Go to Memories
   - Find saved moments
   - Export to phone camera roll

2. **Upload Manually**:
   - Upload to Google Drive/Cloud Storage
   - Process with Gemini API manually

3. **Use Snapchat Memories**:
   - Moments auto-sync to Snapchat
   - Access via Snapchat Memories
   - Download and process

## Next Steps

1. Choose your cloud storage method (Google Cloud Function recommended)
2. Set up the endpoint
3. Configure `CloudUpload.js` with your URL
4. Test with a capture
5. Set up Gemini API processing
6. Enjoy automated sports moment analysis!

## Questions?

- **Where are files now?**: Spectacles device only (persistentStorageSystem)
- **Can I access them?**: Not directly - need cloud upload configured
- **Do I need a server?**: Yes, or use a serverless function (Google Cloud Functions, AWS Lambda, etc.)
- **Cost?**: Google Cloud Functions free tier: 2M invocations/month
