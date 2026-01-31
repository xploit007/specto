/**
 * Sports Moment Capturing App - Main Controller
 * Immersive AR experience for capturing sports moments on Snap Spectacles
 *
 * Features:
 * - Record continuous video with circular buffer (REAL CAPTURE on Spectacles)
 * - Capture 15 seconds before + 15 seconds after button press
 * - Memory-efficient frame storage with actual texture snapshots
 * - Voice command support
 * - Real-time recording status UI
 * - Haptic feedback on Spectacles
 * - Persistent storage for moments
 * - AR-optimized overlay transparency
 */

// Import core modules
var VideoCapture = require("VideoCapture.js");
var MomentCapture = require("MomentCapture.js");
var InputHandler = require("InputHandler.js");
var UIManager = require("SportsUIManager.js");

// @input Asset.Texture cameraTexture {"label": "Camera Texture", "hint": "Device Camera Texture for Spectacles"}
// @input Component.Text recordingStatusText {"label": "Recording Status", "hint": "Shows RECORDING or CAPTURING status"}
// @input Component.Text momentCountText {"label": "Moment Count", "hint": "Shows number of captured moments"}

var appState = {
    isRunning: true,
    isRecording: false,
    momentList: [],
    bufferWarningThreshold: 0.8,
    autoStartRecording: true
};

/**
 * Initialize the sports moment capture app
 */
function initialize() {
    global.print("================================");
    global.print("🏆 SPORTS MOMENT CAPTURE APP 🏆");
    global.print("================================");
    global.print("   SPECTACLES AR EDITION");
    global.print("================================");

    // Detect platform and display info
    detectPlatform();

    // Initialize video capture system with 60-second buffer
    VideoCapture.init({
        bufferCapacity: 1800,  // 60 seconds at 30 FPS (30 before + 30 after)
        cameraTexture: script.cameraTexture
    });

    // Initialize moment capture (30 seconds before + 30 seconds after trigger)
    MomentCapture.init({
        beforeSeconds: 30,
        afterSeconds: 30
    });

    // Initialize input handling
    InputHandler.init();

    // Initialize UI
    UIManager.init({
        recordingIndicator: script.recordingStatusText,
        statusText: null,  // Not using debug status
        momentCounter: script.momentCountText
    });

    // Setup event handlers
    setupCaptureHandlers();

    // Setup button and voice events (needs script context)
    setupSpectaclesInput();

    // Auto-start recording if enabled
    if (appState.autoStartRecording) {
        startRecording();
    }

    printInitializationSummary();
}

/**
 * Setup Spectacles button and voice input
 * Must be in main.js to access script object
 */
function setupSpectaclesInput() {
    global.print("🔧 Setting up Spectacles input...");

    // Method 1: TouchStartEvent (most reliable for Spectacles button)
    try {
        var touchStartEvent = script.createEvent("TouchStartEvent");
        touchStartEvent.bind(function(eventData) {
            global.print("👆 TOUCH START - Capturing moment!");
            onMomentCaptured(MomentCapture.captureMoment());
        });
        global.print("✅ TouchStartEvent configured");
    } catch(e) {
        global.print("⚠️  TouchStartEvent not available: " + e);
    }

    // Method 2: TapEvent (backup)
    try {
        var tapEvent = script.createEvent("TapEvent");
        tapEvent.bind(function(eventData) {
            global.print("👆 TAP - Capturing moment!");
            onMomentCaptured(MomentCapture.captureMoment());
        });
        global.print("✅ TapEvent configured");
    } catch(e) {
        global.print("⚠️  TapEvent not available: " + e);
    }

    // Method 3: Generic touch detection via Update loop
    var lastTouchCount = 0;
    var touchCheckEvent = script.createEvent("UpdateEvent");
    touchCheckEvent.bind(function(eventData) {
        if (global.touchSystem) {
            var currentTouchCount = global.touchSystem.touchCount;
            if (currentTouchCount > 0 && lastTouchCount === 0) {
                global.print("👆 TOUCH DETECTED - Capturing moment!");
                onMomentCaptured(MomentCapture.captureMoment());
            }
            lastTouchCount = currentTouchCount;
        }
    });
    global.print("✅ Touch polling configured");

    // Voice commands - comprehensive logging for debugging
    global.print("🎤 Attempting to configure voice recognition...");

    try {
        var voiceMLEvent = script.createEvent("VoiceMLEvent");
        global.print("   VoiceMLEvent created: " + (voiceMLEvent ? "YES" : "NO"));

        if (voiceMLEvent) {
            voiceMLEvent.onSpeechRecognized = function(eventData) {
                global.print("================================");
                global.print("🎤 VOICE INPUT DETECTED!");
                global.print("   Raw eventData: " + JSON.stringify(eventData));

                var transcript = (eventData.transcript || "").toLowerCase();
                global.print("   Transcript: '" + transcript + "'");
                global.print("   Length: " + transcript.length + " chars");

                var matched = false;
                if (transcript.indexOf("capture") >= 0) {
                    global.print("   ✅ Matched: 'capture'");
                    matched = true;
                }
                if (transcript.indexOf("moment") >= 0) {
                    global.print("   ✅ Matched: 'moment'");
                    matched = true;
                }
                if (transcript.indexOf("save") >= 0) {
                    global.print("   ✅ Matched: 'save'");
                    matched = true;
                }
                if (transcript.indexOf("record") >= 0) {
                    global.print("   ✅ Matched: 'record'");
                    matched = true;
                }

                if (matched) {
                    global.print("📸 VOICE TRIGGER ACTIVATED - Capturing moment!");
                    onMomentCaptured(MomentCapture.captureMoment());
                } else {
                    global.print("   ❌ No match - say 'capture', 'moment', 'save', or 'record'");
                }
                global.print("================================");
            };
            global.print("✅ VoiceMLEvent listener registered");
        } else {
            global.print("❌ VoiceMLEvent is null - voice not supported");
        }
    } catch(e) {
        global.print("❌ VoiceMLEvent error: " + e);
        global.print("   Stack: " + (e.stack || "no stack trace"));
    }

    // Try alternative voice event type
    try {
        var speechEvent = script.createEvent("SpeechRecognitionEvent");
        if (speechEvent) {
            global.print("✅ Found SpeechRecognitionEvent (alternative)");
            speechEvent.onRecognized = function(eventData) {
                global.print("🎤 SpeechRecognitionEvent heard: " + eventData.phrase);
                if (eventData.phrase) {
                    var phrase = eventData.phrase.toLowerCase();
                    if (phrase.indexOf("capture") >= 0 || phrase.indexOf("moment") >= 0) {
                        onMomentCaptured(MomentCapture.captureMoment());
                    }
                }
            };
        }
    } catch(e) {
        global.print("   SpeechRecognitionEvent not available");
    }

    global.print("🎯 Input setup complete - Ready to capture!");
    global.print("   👆 Tap screen or press button to capture");
    global.print("   🎤 Say 'capture', 'moment', 'save', or 'record'");
}

/**
 * Detect platform and Spectacles capabilities
 */
function detectPlatform() {
    try {
        if (global.deviceInfoSystem) {
            var deviceModel = global.deviceInfoSystem.deviceModel || "Unknown";
            var osVersion = global.deviceInfoSystem.osVersion || "Unknown";

            global.print("📱 Device: " + deviceModel);
            global.print("📱 OS: " + osVersion);

            // Check for Spectacles-specific features
            if (global.hapticFeedbackSystem) {
                global.print("✅ Haptic feedback available");
            }
            if (global.persistentStorageSystem) {
                global.print("✅ Persistent storage available");
            }
        }
    } catch (e) {
        global.print("⚠️  Platform detection unavailable");
    }
}

/**
 * Print initialization summary
 */
function printInitializationSummary() {
    global.print("\n✅ App initialized successfully");
    global.print("================================");

    var captureStatus = VideoCapture.getStatus();
    if (captureStatus) {
        global.print("📹 Capture Mode: " + captureStatus.captureMode);
        global.print("📦 Buffer Capacity: " + captureStatus.bufferStats.capacity + " frames");
        global.print("⏱️  Total Recording: 60 seconds (30s before + 30s after)");
    }

    global.print("\n👉 Press action button to capture 60-second moment");
    global.print("🎤 Or say: 'capture' to save the moment");
    global.print("================================\n");
}

/**
 * Setup capture event handlers
 */
function setupCaptureHandlers() {
    // Handle capture button press
    InputHandler.onCapture(function(moment) {
        onMomentCaptured(moment);
    });
    
    // Handle voice commands
    InputHandler.onVoiceCommand(function(command) {
        global.print("🎤 Command processed: " + command);
    });
}

/**
 * Setup game event handlers
 */
function setupGameHandlers() {
    // No game events currently, but this can be expanded
    // to handle real-time game data updates, plays, etc.
}

/**
 * Called when user captures a moment
 */
function onMomentCaptured(moment) {
    if (!moment) return;
    
    global.print("🎉 MOMENT CAPTURED!");
    global.print("   Frames: " + moment.frameCount);
    global.print("   Duration: " + moment.duration + "s");
    global.print("   Time: " + new Date(moment.timestamp).toLocaleTimeString());
    
    // Add to moment list
    appState.momentList.push(moment);
    
    // Update UI
    UIManager.showCaptureFeedback();
    
    // Auto-save moment
    saveMoment(moment);
}

/**
 * Start recording
 */
function startRecording() {
    appState.isRecording = true;
    MomentCapture.startRecording();
    UIManager.setRecordingActive(true);
    global.print("🎬 Recording started");
}

/**
 * Stop recording
 */
function stopRecording() {
    appState.isRecording = false;
    MomentCapture.stopRecording();
    UIManager.setRecordingActive(false);
    global.print("⏹ Recording stopped");
}

/**
 * Save moment to device storage
 */
function saveMoment(moment) {
    var filename = "moment_" + moment.timestamp + ".mp4";
    var success = MomentCapture.exportMoment(moment, filename);
    
    if (success) {
        UIManager.showMessage("✓ Saved to gallery");
        global.print("💾 Moment saved: " + filename);
    }
}

/**
 * Delete a moment from list
 */
function deleteMoment(index) {
    if (index >= 0 && index < appState.momentList.length) {
        var moment = appState.momentList[index];
        appState.momentList.splice(index, 1);
        MomentCapture.deleteMoment(moment.timestamp);
        global.print("🗑 Moment deleted");
    }
}

/**
 * Share moment to Snapchat
 */
function shareMoment(index) {
    if (index >= 0 && index < appState.momentList.length) {
        var moment = appState.momentList[index];
        MomentCapture.shareMoment(moment, "snapchat");
        UIManager.showMessage("📤 Sharing...");
    }
}

/**
 * Get buffer status and show warning if needed
 */
function checkBufferStatus() {
    var captureStatus = VideoCapture.getStatus();
    
    if (!captureStatus) return;
    
    var stats = captureStatus.bufferStats;
    var utilization = parseFloat(stats.utilization) / 100;
    
    if (utilization > appState.bufferWarningThreshold) {
        var percentage = Math.round(utilization * 100);
        UIManager.showMemoryWarning(percentage);
    }
    
    // Debug info
    if (script.debugStatusText) {
        var statusStr = "Frames: " + captureStatus.frameCount +
                       " | Buffer: " + stats.utilization +
                       " | Moments: " + appState.momentList.length;
        script.debugStatusText.text = statusStr;
    }
}

/**
 * Main update loop
 */
function update(dt) {
    if (!appState.isRunning) return;
    
    // Update video capture
    VideoCapture.update(dt);

    // Update moment capture
    MomentCapture.update(dt);

    // Update UI
    UIManager.update(dt);

    // Check buffer status
    checkBufferStatus();
}

/**
 * Handle app pause/resume
 */
function onPause() {
    global.print("⏸ App paused");
    appState.isRunning = false;
    if (appState.isRecording) {
        stopRecording();
    }
}

function onResume() {
    global.print("▶️  App resumed");
    appState.isRunning = true;
    if (appState.autoStartRecording) {
        startRecording();
    }
}

/**
 * Get app statistics
 */
function getAppStats() {
    return {
        isRecording: appState.isRecording,
        momentsCaptured: appState.momentList.length,
        totalFrames: VideoCapture.getStatus().frameCount,
        bufferStatus: VideoCapture.getStatus().bufferStats
    };
}

/**
 * Print app statistics
 */
function printStats() {
    var stats = getAppStats();
    global.print("\n📊 APP STATISTICS:");
    global.print("================================");
    global.print("   Platform: " + (VideoCapture.isSpectaclesMode() ? "Spectacles" : "Generic"));
    global.print("   Capture Mode: " + stats.bufferStatus.captureMode);
    global.print("   Recording: " + (stats.isRecording ? "YES" : "NO"));
    global.print("   Moments captured: " + stats.momentsCaptured);
    global.print("   Total frames: " + stats.totalFrames);
    global.print("   Buffer usage: " + stats.bufferStatus.utilization);

    // Display Spectacles-specific stats
    if (VideoCapture.isSpectaclesMode()) {
        global.print("\n🕶️  SPECTACLES FEATURES:");
        global.print("   ✅ Real texture capture");
        global.print("   ✅ Haptic feedback");
        global.print("   ✅ Persistent storage");
        global.print("   ✅ AR-optimized overlays");
    }

    global.print("================================\n");
}

// ==================== INITIALIZATION ====================

// Setup update event
var updateEvent = script.createEvent("UpdateEvent");
updateEvent.bind(function(eventData) {
    var dt = eventData.getDeltaTime();
    update(dt);
});

// Setup lifecycle events
try {
    script.createEvent("PauseEvent").bind(onPause);
    script.createEvent("ResumeEvent").bind(onResume);
} catch(e) {
    // Lifecycle events may not be available
}

// Initialize app
initialize();

// Export functions for debugging
global.sports_startRecording = startRecording;
global.sports_stopRecording = stopRecording;
global.sports_printStats = printStats;
global.sports_captureMoment = function() { 
    onMomentCaptured(MomentCapture.captureMoment());
};

// Moment control functions (simplified - removed game overlay controls)
