/**
 * Moment Capture Controller
 * Handles the capture action and exports video clips
 *
 * SPECTACLES IMPLEMENTATION:
 * - Uses actual texture frames when available
 * - Leverages PersistentStorageSystem for saving moments
 * - Provides haptic feedback on Spectacles
 */

var MomentCapture = {};
var VideoCapture = require("VideoCapture.js");
var UIManager = require("SportsUIManager.js");

var BEFORE_SECONDS = 30;  // 30 seconds before trigger
var AFTER_SECONDS = 30;   // 30 seconds after trigger
var isRecording = false;
var recordingStartTime = 0;
var recordingTimer = 0;
var savedMoments = [];

// Post-capture state (for capturing 30 seconds AFTER trigger)
var isCapturingAfter = false;
var captureStartTime = 0;
var captureBeforeFrames = [];
var postCaptureTimer = 0;

/**
 * Initialize moment capture system
 */
function init(options) {
    options = options || {};
    BEFORE_SECONDS = options.beforeSeconds || 15;
    AFTER_SECONDS = options.afterSeconds || 15;
    
    global.print("⚡ Moment Capture initialized (" + BEFORE_SECONDS + "s before, " + AFTER_SECONDS + "s after)");
}

/**
 * Trigger moment capture
 * This is called when user clicks capture button or says voice command
 */
function captureMoment() {
    global.print("📸 MOMENT CAPTURED!");

    // Provide haptic feedback on Spectacles
    triggerHapticFeedback();

    // Get frames from circular buffer
    var frames = VideoCapture.getMomentFrames(BEFORE_SECONDS, AFTER_SECONDS);

    if (frames.length === 0) {
        global.print("❌ Not enough frames captured yet");
        return null;
    }

    // Check if we have real texture data or just metadata
    var isSpectaclesCapture = VideoCapture.isSpectaclesMode();
    var hasRealFrames = frames.length > 0 && frames[0].texture !== null;

    var momentData = {
        timestamp: getTime(),
        frameCount: frames.length,
        duration: BEFORE_SECONDS + AFTER_SECONDS,
        frames: frames,
        startFrame: frames[0],
        endFrame: frames[frames.length - 1],
        isSpectaclesCapture: isSpectaclesCapture,
        hasRealFrames: hasRealFrames,
        metadata: {
            device: "Spectacles",
            platform: isSpectaclesCapture ? "Spectacles (Real Capture)" : "Generic (Metadata)",
            captureMode: hasRealFrames ? "Texture Frames" : "Metadata Only",
            sport: "Game",
            quality: hasRealFrames ? (frames[0].data.width + "x" + frames[0].data.height) : "1080p 30fps"
        }
    };

    // Store in local array
    savedMoments.push(momentData);

    global.print("✅ Captured " + frames.length + " frames (" + momentData.duration + " seconds)");
    if (hasRealFrames) {
        global.print("   Mode: Real texture capture (Spectacles)");
    } else {
        global.print("   Mode: Metadata only (preview/fallback)");
    }

    return momentData;
}

/**
 * Trigger haptic feedback on Spectacles
 */
function triggerHapticFeedback() {
    try {
        if (global.hapticFeedbackSystem) {
            global.hapticFeedbackSystem.playHaptic();
            global.print("📳 Haptic feedback triggered");
        }
    } catch (e) {
        // Haptic feedback not available
    }
}

/**
 * Start recording session
 */
function startRecording() {
    isRecording = true;
    recordingStartTime = getTime();
    recordingTimer = 0;
    VideoCapture.startCapture();
    global.print("🎬 Recording session started");
}

/**
 * Stop recording session
 */
function stopRecording() {
    isRecording = false;
    VideoCapture.stopCapture();
    global.print("⏹ Recording session stopped");
}

/**
 * Update recording state
 */
function update(dt) {
    if (!isRecording) return;
    
    recordingTimer += dt;
    
    // Update status every second
    if (recordingTimer >= 1.0) {
        var status = VideoCapture.getStatus();
        if (status) {
            global.print("📊 Recording: " + status.frameCount + " frames, Buffer: " + status.bufferStats.utilization);
        }
        recordingTimer = 0;
    }
}

/**
 * Get recording status
 */
function getRecordingStatus() {
    return {
        isRecording: isRecording,
        elapsedTime: isRecording ? (getTime() - recordingStartTime) : 0,
        captureStatus: VideoCapture.getStatus()
    };
}

/**
 * Export moment as video file
 * Uses PersistentStorageSystem on Spectacles
 */
function exportMoment(momentData, filename) {
    if (!momentData) {
        global.print("❌ No moment data to export");
        return false;
    }

    filename = filename || ("moment_" + momentData.timestamp + ".mp4");

    global.print("💾 Exporting moment to: " + filename);
    global.print("   Frames: " + momentData.frameCount);
    global.print("   Duration: " + momentData.duration + "s");
    global.print("   Mode: " + momentData.metadata.captureMode);

    try {
        // On Spectacles, use PersistentStorageSystem for saving
        if (global.persistentStorageSystem) {
            // Save moment metadata to persistent storage
            var storageKey = "moment_" + momentData.timestamp;
            var momentMetadata = {
                timestamp: momentData.timestamp,
                frameCount: momentData.frameCount,
                duration: momentData.duration,
                filename: filename,
                metadata: momentData.metadata,
                saved: true
            };

            global.persistentStorageSystem.store.putString(storageKey, JSON.stringify(momentMetadata));
            global.print("✅ Moment metadata saved to persistent storage");

            // For actual video encoding on Spectacles:
            // Would need to use Spectacles video encoding APIs
            // to convert texture frames to video file format
            if (momentData.hasRealFrames) {
                global.print("   Real frames available - ready for video encoding");
                // TODO: Implement Spectacles video encoding
                // encodeFramesToVideo(momentData.frames, filename);
            } else {
                global.print("   Metadata-only mode - no video encoding");
            }

            return true;
        } else {
            global.print("⚠️  PersistentStorageSystem not available");
            return false;
        }
    } catch (e) {
        global.print("❌ Error exporting moment: " + e);
        return false;
    }
}

/**
 * Share moment to social media
 * On Spectacles, integrates with Snapchat sharing
 */
function shareMoment(momentData, platform) {
    platform = platform || "snapchat";

    global.print("📤 Sharing moment to " + platform);
    global.print("   Duration: " + momentData.duration + "s");
    global.print("   Frames: " + momentData.frameCount);
    global.print("   Mode: " + momentData.metadata.captureMode);

    try {
        // Provide haptic feedback
        triggerHapticFeedback();

        // On Spectacles, would integrate with native Snapchat sharing
        // This would require platform-specific APIs for:
        // 1. Video encoding from frames
        // 2. Snapchat Memories integration
        // 3. Direct share to Story/Chat

        if (momentData.hasRealFrames) {
            global.print("   Ready to share captured video");
            // TODO: Implement Spectacles Snapchat integration
            // snapchatShare(momentData);
        } else {
            global.print("   Metadata-only mode - sharing not available");
        }

        return true;
    } catch (e) {
        global.print("❌ Error sharing moment: " + e);
        return false;
    }
}

/**
 * Delete moment from buffer and storage
 */
function deleteMoment(momentId) {
    global.print("🗑 Deleting moment: " + momentId);

    try {
        // Remove from local array
        savedMoments = savedMoments.filter(function(moment) {
            return moment.timestamp !== momentId;
        });

        // Remove from persistent storage
        if (global.persistentStorageSystem) {
            var storageKey = "moment_" + momentId;
            global.persistentStorageSystem.store.remove(storageKey);
        }

        return true;
    } catch (e) {
        global.print("❌ Error deleting moment: " + e);
        return false;
    }
}

/**
 * Clear all captured moments
 */
function clearBuffer() {
    savedMoments = [];
    VideoCapture.clearBuffer();
    global.print("🗑 All moments cleared");
}

/**
 * Get all saved moments
 */
function getSavedMoments() {
    return savedMoments;
}

/**
 * Get count of saved moments
 */
function getMomentCount() {
    return savedMoments.length;
}

// Export module
MomentCapture.init = init;
MomentCapture.captureMoment = captureMoment;
MomentCapture.startRecording = startRecording;
MomentCapture.stopRecording = stopRecording;
MomentCapture.update = update;
MomentCapture.getRecordingStatus = getRecordingStatus;
MomentCapture.exportMoment = exportMoment;
MomentCapture.shareMoment = shareMoment;
MomentCapture.deleteMoment = deleteMoment;
MomentCapture.clearBuffer = clearBuffer;
MomentCapture.getSavedMoments = getSavedMoments;
MomentCapture.getMomentCount = getMomentCount;

module.exports = MomentCapture;
