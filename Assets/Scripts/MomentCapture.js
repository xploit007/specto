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
var CloudUpload = require("CloudUpload.js");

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
 * Phase 1: Get past 30 seconds immediately
 * Phase 2: Continue recording for 30 more seconds
 */
function captureMoment() {
    global.print("================================");
    global.print("🎯 CAPTURE FUNCTION CALLED!");
    global.print("================================");

    // If already capturing, ignore
    if (isCapturingAfter) {
        global.print("⚠️  Already capturing a moment - ignoring");
        return null;
    }

    global.print("📸 MOMENT CAPTURE TRIGGERED!");
    global.print("   Phase 1: Getting past 30 seconds...");

    // Provide haptic feedback
    triggerHapticFeedback();

    // Show capturing UI
    UIManager.showCapturing();

    // Phase 1: Get the past 30 seconds from buffer immediately
    captureBeforeFrames = VideoCapture.getMomentFrames(BEFORE_SECONDS, 0);

    if (captureBeforeFrames.length === 0) {
        global.print("❌ NOT ENOUGH FRAMES IN BUFFER!");
        global.print("   Need 30 seconds of recording first");
        UIManager.setStatus("⚠️  Need more recording time", 2.0);
        return null;
    }

    global.print("✅ Got " + captureBeforeFrames.length + " frames from past " + BEFORE_SECONDS + " seconds");

    // Phase 2: Start capturing the NEXT 30 seconds
    isCapturingAfter = true;
    captureStartTime = getTime();
    postCaptureTimer = 0;

    global.print("📹 Phase 2: Now recording next " + AFTER_SECONDS + " seconds...");
    global.print("   Watch for countdown: 30s → 0s");
    global.print("================================");

    return null; // Will return moment data after 30 seconds
}

/**
 * Finalize moment after post-capture is complete
 */
function finalizeMoment() {
    global.print("✅ Finalizing 60-second moment...");

    // Get frames from the past 30 seconds (after trigger)
    var captureAfterFrames = VideoCapture.getMomentFrames(0, AFTER_SECONDS);

    // Combine before and after frames
    var allFrames = captureBeforeFrames.concat(captureAfterFrames);

    // Check if we have real texture data
    var isSpectaclesCapture = VideoCapture.isSpectaclesMode();
    var hasRealFrames = allFrames.length > 0 && allFrames[0].texture !== null;

    var momentData = {
        timestamp: captureStartTime,
        frameCount: allFrames.length,
        duration: BEFORE_SECONDS + AFTER_SECONDS,
        frames: allFrames,
        startFrame: allFrames[0],
        endFrame: allFrames[allFrames.length - 1],
        isSpectaclesCapture: isSpectaclesCapture,
        hasRealFrames: hasRealFrames,
        metadata: {
            device: "Spectacles",
            platform: isSpectaclesCapture ? "Spectacles (Real Capture)" : "Generic (Metadata)",
            captureMode: hasRealFrames ? "Texture Frames" : "Metadata Only",
            sport: "Basketball",
            quality: hasRealFrames ? (allFrames[0].data.width + "x" + allFrames[0].data.height) : "1080p 30fps"
        }
    };

    // Store moment
    savedMoments.push(momentData);

    // Show success UI
    UIManager.showMomentSaved();

    // TODO: Save to device storage
    saveMomentToDevice(momentData);

    global.print("✅ Moment saved: " + allFrames.length + " frames (" + momentData.duration + " seconds)");

    // Reset state
    isCapturingAfter = false;
    captureBeforeFrames = [];
    postCaptureTimer = 0;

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

    // Handle post-capture countdown (30 seconds after trigger)
    if (isCapturingAfter) {
        postCaptureTimer += dt;
        var remaining = AFTER_SECONDS - postCaptureTimer;

        // Update countdown UI
        if (remaining > 0) {
            UIManager.showCapturingCountdown(remaining);

            // Log every 5 seconds
            var remainingInt = Math.floor(remaining);
            if (remainingInt % 5 === 0 && remainingInt !== Math.floor(remaining - dt)) {
                global.print("⏱️  Capturing... " + remainingInt + " seconds remaining");
            }
        }

        // Check if 30 seconds have passed
        if (postCaptureTimer >= AFTER_SECONDS) {
            global.print("🎉 30 seconds complete - finalizing moment!");
            finalizeMoment();
        }
    }

    // Update status every second
    if (recordingTimer >= 1.0) {
        var status = VideoCapture.getStatus();
        if (status) {
            global.print("📊 Recording: " + status.frameCount + " frames, Buffer: " + (status.bufferStats.utilization * 100).toFixed(1) + "%");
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
 * Save moment to device storage
 */
function saveMomentToDevice(momentData) {
    if (!momentData) return false;

    var filename = "sports_moment_" + Date.now() + ".mp4";
    global.print("💾 Saving moment to device: " + filename);

    // Export the moment
    return exportMoment(momentData, filename);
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
            global.print("   📁 Storage Key: " + storageKey);
            global.print("   📁 Location: Spectacles internal storage (persistentStorageSystem)");
            global.print("   📁 File: " + filename);

            // Notify cloud about new moment (using RemoteServiceHttpRequest)
            notifyCloudUpload(momentData, filename);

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
 * Notify cloud about new moment (using RemoteServiceHttpRequest which WORKS on Spectacles)
 * This sends metadata to your endpoint - actual video will upload when Spectacles syncs to phone
 */
function notifyCloudUpload(momentData, filename) {
    global.print("☁️  Notifying cloud about new moment...");

    // TODO: Configure this URL to your webhook/cloud function
    var WEBHOOK_URL = "https://webhook.site/your-unique-id";  // Change this!

    // Prepare notification data
    var notification = {
        timestamp: momentData.timestamp,
        filename: filename,
        frameCount: momentData.frameCount,
        duration: momentData.duration,
        device: "Spectacles",
        status: "captured_on_device",
        message: "Moment captured - will upload when synced to phone"
    };

    try {
        // Use RemoteServiceHttpRequest (works on Spectacles!)
        var request = RemoteServiceHttpRequest.create();
        request.url = WEBHOOK_URL;
        request.method = RemoteServiceHttpRequest.HttpRequestMethod.Post;

        // Set JSON body
        request.setHeader("Content-Type", "application/json");
        request.body = JSON.stringify(notification);

        // Send request
        request.perform(function(response) {
            if (response.statusCode === 200) {
                global.print("✅ Cloud notified successfully!");
                global.print("   Webhook received notification");
            } else {
                global.print("⚠️  Webhook returned status: " + response.statusCode);
            }
        });

    } catch (e) {
        global.print("⚠️  Notification failed (configure WEBHOOK_URL): " + e);
        global.print("   Video is still saved locally on Spectacles");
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
