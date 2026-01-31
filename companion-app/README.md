# Spectacles Moments Upload Companion App

## Why This Is Needed

**Problem**: Spectacles Lens Studio doesn't support HTTP requests (no `RemoteServiceModule`)
**Solution**: Export from Spectacles app → Process with this companion script → Gemini API

## What This Does

1. Takes videos exported from Spectacles app
2. Uploads to Google Cloud Storage
3. Analyzes with Gemini API
4. Saves analysis for creating highlights

## Setup

### 1. Install Dependencies

```bash
cd companion-app
pip install -r requirements.txt
```

### 2. Configure Google Cloud

```bash
# Set up Google Cloud credentials
export GOOGLE_APPLICATION_CREDENTIALS="path/to/your-service-account-key.json"

# Or use gcloud auth
gcloud auth application-default login
```

### 3. Set Your API Keys

Edit `upload_spectacles_moments.py`:

```python
CLOUD_STORAGE_BUCKET = "your-bucket-name"  # Your GCS bucket
GEMINI_API_KEY = "your-gemini-api-key"     # Get from https://aistudio.google.com
```

## Usage

### Process Single Video

```bash
# After exporting from Spectacles app
python upload_spectacles_moments.py sports_moment_1769896694322.mp4
```

Output:
```
📤 Uploading sports_moment_1769896694322.mp4 to gs://your-bucket/spectacles-moments/
✅ Uploaded! URL: https://storage.googleapis.com/...
🤖 Uploading to Gemini API...
🔍 Analyzing sports moment...

============================================================
🎯 GEMINI ANALYSIS:
============================================================
This is a basketball game. The key action is a 3-point shot attempt
from the corner. The shot was taken at approximately 12 seconds into
the clip and appears to be successful based on the player's reaction.

Suggested highlights:
1. Shot preparation (8-10s)
2. Shot execution (11-13s)
3. Reaction and celebration (14-16s)
============================================================

💾 Analysis saved to: sports_moment_1769896694322_analysis.txt
```

### Watch Folder (Auto-Process)

```bash
# Point to where Spectacles app exports videos
python upload_spectacles_moments.py --watch ~/Documents/Spectacles/
```

This will automatically process any new `sports_moment_*.mp4` files.

## Workflow

### Complete End-to-End Process:

1. **On Spectacles**: Say "GO" or "YES" to capture 60-second moment
2. **On Spectacles App** (phone):
   - Open Spectacles app
   - Go to Memories
   - Find moment → Export to camera roll
3. **On Computer**:
   ```bash
   python upload_spectacles_moments.py ~/Downloads/sports_moment_*.mp4
   ```
4. **Get Results**: Gemini analysis + cloud storage URL

## Advanced: Automated Sync

Set up automatic sync from Spectacles app export folder:

### macOS/Linux (using launchd/cron):

```bash
# Create a watch script
cat > ~/spectacles-watch.sh << 'EOF'
#!/bin/bash
cd ~/Gemini3Hacks/companion-app
python upload_spectacles_moments.py --watch ~/Pictures/Spectacles/
EOF

chmod +x ~/spectacles-watch.sh

# Run in background
nohup ~/spectacles-watch.sh &
```

### Windows (using Task Scheduler):

1. Create batch file `spectacles-watch.bat`:
```bat
@echo off
cd C:\Users\YourName\Desktop\Gemini3Hacks\companion-app
python upload_spectacles_moments.py --watch "C:\Users\YourName\Pictures\Spectacles"
```

2. Task Scheduler → Create Task → Run at startup

## Example Gemini Integration

The script can be extended to:

- **Auto-clip highlights**: Extract key moments based on Gemini analysis
- **Generate captions**: Add text overlays
- **Social media upload**: Post to Instagram/TikTok
- **Real-time processing**: Process as videos appear

Example extension:

```python
def create_highlight_reel(video_path, analysis):
    """Use Gemini analysis to create highlight clips"""
    import cv2
    from moviepy.editor import VideoFileClip

    # Parse Gemini's suggested timestamps
    highlights = parse_highlight_times(analysis)

    # Create clips
    clips = []
    video = VideoFileClip(video_path)

    for start, end in highlights:
        clips.append(video.subclip(start, end))

    # Combine and export
    final = concatenate_videoclips(clips)
    final.write_videofile("highlight_reel.mp4")
```

## Troubleshooting

**Error: "RemoteServiceModule not found"**
- This is expected on Spectacles - use this companion app instead

**Error: "No such file or directory"**
- Make sure video is exported from Spectacles app first
- Check the path is correct

**Error: "Invalid API key"**
- Get Gemini API key from https://aistudio.google.com
- Set in script or environment variable

**Videos not uploading?**
- Check Google Cloud credentials
- Verify bucket name exists
- Check bucket permissions

## Alternative: Snapchat Memories API

If you want automatic sync without manual export:

1. Moments auto-sync to Snapchat Memories
2. Use Snapchat API to access
3. Process from there

(Requires Snapchat API access - contact Snap Inc for partnership)
