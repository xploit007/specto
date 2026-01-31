# Simple Guide: Spectacles → Gemini API

## What You Have Now

✅ Spectacles lens that captures 60-second sports moments with voice commands
✅ Videos saved on Spectacles device

## What You Want

🎯 Get videos to Google Gemini API for AI analysis and processing

## The Complete Workflow (3 Simple Steps)

### Step 1: Capture on Spectacles (DONE - Already Working!)

- Put on Spectacles
- Say **"GO"** or **"YES"** or **"STOP"**
- Spectacles captures 60 seconds (30s before + 30s after)
- Saved automatically to device

### Step 2: Get Videos Off Spectacles

Spectacles videos sync to Snapchat automatically. Here's how to get them:

#### Option A: Via Snapchat (Easiest)

1. **Connect Spectacles to WiFi**
   - Videos auto-sync to your Snapchat account

2. **Open Snapchat on your phone**
   - Swipe up from camera screen
   - This opens "Memories" (where Spectacles videos go)
   - Look for videos with Spectacles icon

3. **Download video**
   - Tap the video
   - Tap the 3 dots (⋯)
   - "Export Snap" or "Save to Camera Roll"

#### Option B: Direct USB Transfer (Faster)

1. **Connect Spectacles to computer via USB-C**
2. **Spectacles shows as external drive**
3. **Copy video files** from device to computer

#### Option C: Spectacles App

Some Spectacles have a companion app:
- Open Spectacles app on phone
- Find captured videos
- Export to phone

### Step 3: Upload to Gemini API

**ONE-TIME SETUP (2 minutes):**

```bash
# 1. Install Gemini library
pip install google-genai

# 2. Get API key
# Go to: https://aistudio.google.com
# Click "Get API key"
# Copy your key

# 3. Edit simple_upload.py
# Replace YOUR_API_KEY_HERE with your actual key
```

**EVERY TIME YOU HAVE A VIDEO:**

```bash
python simple_upload.py sports_moment.mp4
```

**That's it!** Gemini will analyze and tell you:
- What sport
- What happened
- Key moments
- Suggested highlight clips

## Example Output

```bash
$ python simple_upload.py basketball_dunk.mp4

🏈 Processing Spectacles video: basketball_dunk.mp4
   File size: 45.2 MB

📤 Uploading to Gemini API...
✅ Uploaded! File: files/abc123xyz

🤖 Analyzing sports moment with Gemini...

======================================================================
🎯 GEMINI ANALYSIS:
======================================================================

1. SPORT: Basketball
2. KEY ACTION: Slam dunk from fast break
3. KEY MOMENT: 0:42-0:45
4. MAIN SUBJECTS:
   - Player #23 (dunker)
   - Defender attempting block
   - Crowd in background
5. HIGHLIGHT POTENTIAL: High - exciting fast break dunk
6. SUGGESTED CLIPS:
   - 0:38-0:46: Full play sequence
   - 0:42-0:44: Just the dunk
   - 0:44-0:48: Crowd reaction

The play starts with a steal at 0:38, followed by a fast break.
Player #23 drives to the basket and executes a two-handed slam dunk
over a defender at 0:42. The crowd erupts in celebration.

======================================================================

💾 Analysis saved to: basketball_dunk_gemini_analysis.txt
```

## What the "Companion App" Means

The "companion app" is just this Python script (`simple_upload.py`) that:
1. Takes your video file
2. Uploads it to Gemini API
3. Gets AI analysis back
4. Saves the results

It runs on your **computer** (not Spectacles, not phone).

## Why Can't Spectacles Upload Directly?

Snapchat Spectacles can't make internet requests from the lens code.
It's a security/platform limitation.

So the flow is:
```
Spectacles → Snapchat/USB → Computer → Gemini API
```

Not:
```
Spectacles → Gemini API ❌ (not possible)
```

## Quick Reference

| Step | What | Where |
|------|------|-------|
| 1. Capture | Say "GO" | On Spectacles |
| 2. Sync | Auto-sync | Spectacles → Snapchat |
| 3. Download | Export video | Snapchat → Phone/Computer |
| 4. Process | Run script | Computer → Gemini API |

## Troubleshooting

**Q: Where is Memories in Snapchat?**
A: Swipe up from the camera screen. It's the bottom section.

**Q: My videos aren't syncing to Snapchat**
A: Make sure:
- Spectacles are connected to WiFi
- Snapchat is logged in with same account
- Spectacles app has permissions

**Q: Can I bulk process all videos?**
A: Yes! Modify script or run in loop:
```bash
for video in *.mp4; do
    python simple_upload.py "$video"
done
```

**Q: Does this cost money?**
A: Gemini 2.0 Flash is very cheap:
- ~$0.01-0.05 per 60-second video
- Free tier: 1500 requests/day

**Q: What can Gemini do with the video?**
A:
- Identify sports plays
- Suggest highlights
- Generate captions
- Detect key moments
- Analyze player positions
- Create summaries

## Next Steps

1. **Get a video off Spectacles** (via Snapchat/USB)
2. **Set up simple_upload.py** (add your API key)
3. **Run it**: `python simple_upload.py video.mp4`
4. **See the magic!**

After Gemini analyzes it, you can:
- Use timestamps to cut highlight clips
- Generate social media captions
- Auto-tag moments
- Build a searchable highlight library

---

Need help? Check:
- Gemini API docs: https://ai.google.dev/gemini-api/docs
- Snapchat help: https://support.snapchat.com
