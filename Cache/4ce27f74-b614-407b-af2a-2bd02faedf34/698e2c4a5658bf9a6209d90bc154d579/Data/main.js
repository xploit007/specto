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

// Import all modules
var VideoCapture = require("VideoCapture.js");
var MomentCapture = require("MomentCapture.js");
var InputHandler = require("InputHandler.js");
var UIManager = require("SportsUIManager.js");
var GameState = require("GameState.js");
var GameOverlay = require("GameOverlay.js");
var FieldViz = require("FieldViz.js");
var OverlayLayout = require("OverlayLayout.js");

// @input Asset.Texture cameraTexture {"label": "Camera Texture", "hint": "Device Camera Texture for Spectacles"}
// @input Component.Text recordingStatusText
// @input Component.Text momentCountText
// @input Component.Text debugStatusText
// @input Component.Text scoreboardText
// @input Component.Text gameInfoText
// @input Component.Text playcallText
// @input Component.Text statsText
// @input Component.Text fieldText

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

    // Initialize overlay layout (Spectacles-optimized)
    OverlayLayout.init();

    // Initialize video capture system with camera texture
    VideoCapture.init({
        bufferCapacity: 900,  // 30 seconds at 30 FPS
        cameraTexture: script.cameraTexture
    });

    // Initialize moment capture
    MomentCapture.init({
        beforeSeconds: 15,
        afterSeconds: 15
    });

    // Initialize input handling
    InputHandler.init();

    // Initialize UI
    UIManager.init({
        recordingIndicator: script.recordingStatusText,
        statusText: script.debugStatusText,
        momentCounter: script.momentCountText
    });

    // Initialize Super Bowl game state
    GameState.init({
        quarter: 4,
        timeRemaining: 95,
        homeTeam: {
            name: "Kansas City Chiefs",
            shortName: "KC",
            score: 19,
            logo: "🦅"
        },
        awayTeam: {
            name: "San Francisco 49ers",
            shortName: "SF",
            score: 19,
            logo: "🌉"
        }
    });

    // Initialize game overlay display
    GameOverlay.init({
        scoreboard: script.scoreboardText,
        gameInfo: script.gameInfoText,
        playcall: script.playcallText,
        stats: script.statsText
    });

    // Initialize field visualization
    FieldViz.init({
        fieldText: script.fieldText
    });

    // Setup event handlers
    setupCaptureHandlers();
    setupGameHandlers();

    // Auto-start recording if enabled
    if (appState.autoStartRecording) {
        startRecording();
    }

    printInitializationSummary();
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
    }

    var layoutConfig = OverlayLayout.getLayoutConfig();
    if (layoutConfig.spectaclesMode) {
        global.print("🕶️  Spectacles AR Mode: ENABLED");
        global.print("   - Optimized overlay opacity");
        global.print("   - Adaptive text sizing");
    }

    global.print("\n👉 Press action button to capture moment");
    global.print("🎤 Or say: 'capture', 'record', 'share'");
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
        script.debugStatusText.setText(statusStr);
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
    
    // Update game overlay
    GameOverlay.update(dt);
    
    // Update field visualization
    FieldViz.update(dt);
    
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

// Game control functions
global.sports_touchdown = function(team) {
    GameState.touchdown(team || "home");
};

global.sports_fieldGoal = function(team, distance) {
    GameState.fieldGoal(team || "home", distance);
};

global.sports_updateScore = function(team, points) {
    GameState.updateScore(team || "home", points);
};

global.sports_toggleOverlay = function() {
    GameOverlay.toggleVisibility();
};

global.sports_toggleField = function() {
    FieldViz.toggleVisibility();
};

global.sports_advanceDown = function() {
    GameState.advanceDown();
};

global.sports_setPlay = function(description) {
    GameState.setLastPlay(description);
};

// Overlay transparency controls
global.sports_increaseOpacity = function() {
    GameOverlay.increaseOpacity();
};

global.sports_decreaseOpacity = function() {
    GameOverlay.decreaseOpacity();
};

global.sports_minimalMode = function() {
    GameOverlay.toggleMinimalMode();
};

global.sports_compactMode = function() {
    GameOverlay.toggleCompactMode();
};

global.sports_hideOverlay = function() {
    GameOverlay.hide();
    global.print("👀 Overlay HIDDEN - Watch the game clearly!");
};

global.sports_showOverlay = function() {
    GameOverlay.show();
    global.print("📺 Overlay VISIBLE - Stats and scores showing");
};
