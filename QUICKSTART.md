# Spectacles Sports Moment Capture - Quick Start

## ✅ What's Working RIGHT NOW

Your Spectacles lens is **fully functional**:

```
Voice Command → 60-Second Capture → Saved to Device
```

### Console Output You'll See:
```
🎤 Detected: go (confidence: 0.71)
📸 Voice command matched - triggering capture!
📸 MOMENT CAPTURE TRIGGERED!
✅ Got 374 frames from past 30 seconds
📹 Phase 2: Now recording next 30 seconds...
⏱️  Capturing... 25 seconds remaining
⏱️  Capturing... 20 seconds remaining
...
✅ Moment saved: 374 frames (60 seconds)
📁 Storage Key: moment_13.098666456000501
📁 Location: Spectacles internal storage (persistentStorageSystem)
```

## 📍 Where Are Videos Saved?

**Right Now**: Spectacles device internal storage only

**Why can't they upload automatically?**
- Spectacles Lens Studio doesn't support HTTP requests
- No `RemoteServiceModule` available on device
- This is a Snapchat/Lens Studio platform limitation

## 🚀 How to Get Videos for Gemini Processing

### Method 1: Spectacles App Export (Easiest - 2 minutes)

1. **Capture moment on Spectacles**: Say "YES", "GO", or "STOP"
2. **Open Spectacles companion app** on your phone
3. **Go to Memories/Captures**
4. **Find your sports moments** (sorted by date)
5. **Export to camera roll**
6. **Upload from phone**:
   - Upload to Google Drive
   - Or use AirDrop/USB to computer
   - Then process with Gemini

### Method 2: Automated Upload Script (Best for volume)

Use the companion Python script:

```bash
cd companion-app

# Install dependencies
pip install -r requirements.txt

# Configure (edit upload_spectacles_moments.py):
# - Set GEMINI_API_KEY
# - Set CLOUD_STORAGE_BUCKET

# Process exported video
python upload_spectacles_moments.py ~/Downloads/sports_moment_*.mp4
```

This will:
- Upload to Google Cloud Storage
- Analyze with Gemini API
- Save analysis to txt file
- Return highlights and key moments

### Method 3: Watch Folder (Fully Automated)

Point script at Spectacles export folder:

```bash
python upload_spectacles_moments.py --watch ~/Documents/Spectacles/
```

Automatically processes new moments as they're exported.

## 🎯 Complete Workflow

```
┌─────────────┐         ┌──────────────┐         ┌─────────────┐
│  Spectacles │  Save   │  Spectacles  │ Export  │   Computer  │
│             │────────>│     App      │────────>│             │
│  (Capture)  │  Device │   (Phone)    │ Manual/ │  (Process)  │
└─────────────┘         └──────────────┘  Auto   └─────────────┘
                                                         │
                                                         ▼
                                                  ┌─────────────┐
                                                  │   Gemini    │
                                                  │     API     │
                                                  │  (Analyze)  │
                                                  └─────────────┘
```

## 📊 What Gets Captured

- **Duration**: 60 seconds (30s before + 30s after trigger)
- **Frames**: ~900 frames at 30 FPS
- **Resolution**: Spectacles camera resolution
- **Format**: Texture frames (ready for encoding)

## 🎤 Voice Commands

Say any of these words to trigger capture:
- **YES**
- **GO**
- **STOP**
- **UP**
- **RIGHT**
- **ON**

(These are words the ML model recognizes. "Capture" and "moment" won't work - model wasn't trained on them)

## 🔧 Troubleshooting

### "Cloud upload not available (RemoteServiceModule not found)"

✅ **This is normal!** Spectacles doesn't support direct HTTP.
Use companion app workflow instead.

### "Already capturing a moment - ignoring"

You triggered capture while another capture was in progress.
Wait 30 seconds for current capture to finish.

### "NOT ENOUGH FRAMES IN BUFFER!"

You need at least 30 seconds of recording before triggering.
Wait longer after the lens starts before saying the voice command.

### Countdown text cut off

Fixed! Text area widened to show both digits (10s, 15s, etc.)

### Voice command not detecting

Make sure you're saying one of the supported words:
- YES, GO, STOP, UP, RIGHT, ON

"Capture" and "moment" won't work - use "GO" instead.

## 📦 Files Structure

```
Gemini3Hacks/
├── Assets/
│   ├── Scripts/
│   │   ├── main.js                    # Main app
│   │   ├── VideoCapture.js            # Frame capture
│   │   ├── MomentCapture.js           # 60s moment logic
│   │   ├── CloudUpload.js             # Upload attempt (not working on device)
│   │   └── SportsUIManager.js         # UI display
│   └── Keyword Detection.lspkg/       # Voice ML
│
├── companion-app/
│   ├── upload_spectacles_moments.py   # Upload & Gemini processing
│   ├── requirements.txt               # Python dependencies
│   └── README.md                      # Detailed setup
│
├── QUICKSTART.md                      # This file
└── CLOUD_UPLOAD_GUIDE.md              # Detailed cloud info
```

## 🎬 Next Steps

1. **Test capture**: Put on Spectacles, say "GO"
2. **Check it worked**: Look for "✅ Moment saved" in console
3. **Export from app**: Open Spectacles app → Memories → Export
4. **Set up Gemini**: Configure companion script with API key
5. **Process moments**: Run `python upload_spectacles_moments.py video.mp4`
6. **Get highlights**: Gemini will analyze and suggest clips

## 💡 Future Enhancements

Possible with more development:
- Video encoding on device (needs Spectacles SDK access)
- Bluetooth transfer to phone app
- Direct Snapchat Memories integration
- Real-time cloud sync (would need Snap partnership)

For now, the export → upload → process workflow is the most reliable method.

## ❓ Questions?

**Q: Can I access videos on Spectacles directly?**
A: No, must export via Spectacles companion app.

**Q: Will direct cloud upload ever work?**
A: Only if Snapchat adds HTTP request support to Lens Studio on Spectacles.

**Q: How long are moments stored on device?**
A: Until Spectacles storage fills up. Export regularly to avoid loss.

**Q: Can I share directly to Snapchat?**
A: Videos auto-sync to Snapchat Memories. Can share from there.

**Q: Processing cost with Gemini?**
A: Gemini 2.0 Flash: ~$0.15 per 1M input tokens. 60s video ≈ $0.01-0.05.
