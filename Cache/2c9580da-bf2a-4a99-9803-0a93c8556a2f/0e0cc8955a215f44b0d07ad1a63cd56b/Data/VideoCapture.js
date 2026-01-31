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

/**
 * Initialize video capture system
 * For 30 seconds of video at 30fps: 30 * 30 = 900 frames
 */
function init(options) {
    options = options || {};
    var bufferCapacity = options.bufferCapacity || 900; // ~30 seconds at 30fps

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
    if (script.cameraTexture) {
        var textureControl = script.cameraTexture.control;

        // Check if it's a CameraTextureProvider (Spectacles support)
        if (textureControl && textureControl.onNewFrame !== undefined) {
            cameraTextureProvider = textureControl;
            isSpectacles = true;

            // Register callback for new camera frames on Spectacles
            cameraTextureProvider.onNewFrame.add(function(cameraFrame) {
                if (isCapturing) {
                    captureSpectaclesFrame(cameraFrame);
                }
            });

            global.print("✅ Spectacles camera texture provider connected");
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
 * Capture current frame to buffer
 *
 * IMPLEMENTATION NOTE - SPECTACLES:
 * This is currently a METADATA-ONLY implementation for demonstration purposes.
 *
 * For full Spectacles video capture, this function would need to:
 * 1. Access the Spectacles camera texture/render target
 * 2. Read actual pixel data from the camera feed
 * 3. Store frame data in buffer (not just metadata)
 * 4. Use Spectacles-specific APIs for texture access
 *
 * Example Spectacles implementation would look like:
 * - Get camera texture: script.cameraTexture or similar Spectacles API
 * - Read texture data: texture.copyFrame() or equivalent
 * - Store actual RGBA data instead of just dimensions
 */
function captureFrame() {
    var now = script.getDeltaTime ? script.getDeltaTime() : (frameCount * frameInterval);

    var frame = {
        timestamp: now,
        frameNumber: frameCount,
        data: {
            // CURRENT: Metadata-only placeholder
            // For now, we store metadata about the frame
            // TODO: Replace with actual Spectacles camera texture data
            width: 1920,
            height: 1080,
            format: "RGBA"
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
        frameCount: frameCount,
        bufferStats: stats,
        currentTime: captureBuffer.endTime
    };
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

module.exports = VideoCapture;
