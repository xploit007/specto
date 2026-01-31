/**
 * Video Capture Manager
 * Captures frames from the device camera into circular buffer
 *
 * SPECTACLES IMPLEMENTATION:
 * Uses CameraTextureProvider.onNewFrame event and Texture.copyFrame()
 * to capture actual camera frames on Spectacles hardware.
 */

// @input Asset.Texture cameraTexture {"label": "Camera Texture", "hint": "Device Camera Texture"}

var VideoCapture = {};
var CircularBuffer = require("CircularBuffer.js");

var captureBuffer = null;
var isCapturing = false;
var frameCount = 0;
var captureStartTime = 0;
var targetFrameRate = 30; // 30 FPS for smooth video
var frameInterval = 1.0 / targetFrameRate;
var frameTimer = 0;
var cameraTextureProvider = null;
var isSpectacles = false;
var cameraTexture = null; // Store camera texture passed from main

/**
 * Initialize video capture system
 * For 30 seconds of video at 30fps: 30 * 30 = 900 frames
 */
function init(options) {
    options = options || {};
    var bufferCapacity = options.bufferCapacity || 900; // ~30 seconds at 30fps

    // Store camera texture from options
    cameraTexture = options.cameraTexture || null;

    captureBuffer = CircularBuffer.create(bufferCapacity);
    isCapturing = true;
    frameCount = 0;

    // Detect if running on Spectacles and setup camera texture access
    setupCameraTexture();

    global.print("📹 Video capture initialized - Buffer capacity: " + bufferCapacity + " frames");
    if (isSpectacles) {
        global.print("   Platform: Spectacles (real frame capture enabled)");
    } else {
        global.print("   Platform: Generic (metadata-only mode)");
    }

    return captureBuffer;
}

/**
 * Setup camera texture for Spectacles
 * Detects if running on Spectacles and configures real frame capture
 */
function setupCameraTexture() {
    // Check if we have a camera texture input
    if (cameraTexture) {
        var textureControl = cameraTexture.control;

        // Check if it's a CameraTextureProvider (Spectacles support)
        if (textureControl && textureControl.onNewFrame !== undefined) {
            try {
                cameraTextureProvider = textureControl;

                // Register callback for new camera frames on Spectacles
                // This will only work on actual Spectacles hardware, not in preview
                cameraTextureProvider.onNewFrame.add(function(cameraFrame) {
                    if (isCapturing) {
                        captureSpectaclesFrame(cameraFrame);
                    }
                });

                isSpectacles = true;
                global.print("✅ Spectacles camera texture provider connected");
            } catch (e) {
                global.print("⚠️  onNewFrame API not available (running in preview/simulator)");
                global.print("   Falling back to metadata-only mode");
                isSpectacles = false;
            }
        } else {
            global.print("⚠️  Camera texture available but not Spectacles CameraTextureProvider");
        }
    } else {
        global.print("⚠️  No camera texture input - using metadata-only mode");
    }
}

/**
 * Called each frame to capture video data
 * On Spectacles, actual frame capture happens via onNewFrame callback
 * This update loop is only used for fallback/metadata mode
 */
function update(dt) {
    if (!isCapturing || !captureBuffer) return;

    // On Spectacles, frame capture is driven by camera onNewFrame events
    // Only use timer-based capture for fallback mode
    if (!isSpectacles) {
        frameTimer += dt;

        // Only capture at target frame rate
        if (frameTimer >= frameInterval) {
            captureFrame();
            frameTimer = 0;
        }
    }
}

/**
 * Capture frame on Spectacles using real camera texture
 * Called by onNewFrame event when new camera frame is available
 */
function captureSpectaclesFrame(cameraFrame) {
    var now = getTime();

    try {
        // Copy the current camera frame texture
        var frameTexture = cameraTexture.copyFrame();

        var frame = {
            timestamp: now,
            frameNumber: frameCount,
            cameraFrame: cameraFrame,  // CameraFrame metadata
            texture: frameTexture,     // Actual texture snapshot
            data: {
                width: frameTexture.getWidth(),
                height: frameTexture.getHeight(),
                format: frameTexture.getFormat(),
                timestamp: cameraFrame.timestampMs
            }
        };

        captureBuffer.add(frame);
        frameCount++;
    } catch (e) {
        global.print("⚠️  Error capturing Spectacles frame: " + e);
        // Fall back to metadata-only
        captureFrameMetadata(now);
    }
}

/**
 * Capture current frame to buffer (FALLBACK MODE - Metadata only)
 *
 * This fallback is used when:
 * - Not running on Spectacles
 * - Camera texture not available
 * - For preview/testing purposes
 */
function captureFrame() {
    var now = getTime();
    captureFrameMetadata(now);
}

/**
 * Capture frame metadata only (no actual texture data)
 */
function captureFrameMetadata(timestamp) {
    var frame = {
        timestamp: timestamp,
        frameNumber: frameCount,
        texture: null,  // No actual texture in fallback mode
        data: {
            // Metadata-only placeholder
            width: 1920,
            height: 1080,
            format: "RGBA",
            isMetadataOnly: true
        }
    };

    captureBuffer.add(frame);
    frameCount++;
}

/**
 * Get frames for moment capture (before + after)
 * Returns frames from: [currentTime - before] to [currentTime + after]
 */
function getMomentFrames(beforeSeconds, afterSeconds) {
    if (!captureBuffer) return [];
    
    var currentTime = captureBuffer.endTime;
    var startTime = currentTime - beforeSeconds;
    var endTime = currentTime + afterSeconds;
    
    // For future frames, we'll get what we have
    endTime = Math.min(endTime, captureBuffer.endTime);
    
    return captureBuffer.getFramesInRange(startTime, endTime);
}

/**
 * Get current buffer status
 */
function getStatus() {
    if (!captureBuffer) return null;

    var stats = captureBuffer.getStats();
    return {
        isCapturing: isCapturing,
        isSpectacles: isSpectacles,
        captureMode: isSpectacles ? "Real Texture Capture" : "Metadata Only",
        frameCount: frameCount,
        bufferStats: stats,
        currentTime: captureBuffer.endTime
    };
}

/**
 * Check if running on Spectacles with real capture
 */
function isSpectaclesMode() {
    return isSpectacles;
}

/**
 * Start capturing
 */
function startCapture() {
    isCapturing = true;
    global.print("🔴 Recording started");
}

/**
 * Stop capturing
 */
function stopCapture() {
    isCapturing = false;
    global.print("⏹ Recording stopped");
}

/**
 * Clear buffer
 */
function clearBuffer() {
    if (captureBuffer) {
        captureBuffer.clear();
        frameCount = 0;
    }
}

/**
 * Get the capture buffer
 */
function getBuffer() {
    return captureBuffer;
}

// Export module
VideoCapture.init = init;
VideoCapture.update = update;
VideoCapture.getMomentFrames = getMomentFrames;
VideoCapture.getStatus = getStatus;
VideoCapture.startCapture = startCapture;
VideoCapture.stopCapture = stopCapture;
VideoCapture.clearBuffer = clearBuffer;
VideoCapture.getBuffer = getBuffer;
VideoCapture.isSpectaclesMode = isSpectaclesMode;

module.exports = VideoCapture;
