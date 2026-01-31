/**
 * UI Manager for Sports Moment App
 * Displays recording status, capture feedback, and moment info
 */

var UIManager = {};

var recordingUI = null;
var statusUI = null;
var momentCounterUI = null;
var isUIVisible = false;
var recordingActive = false;
var momentCount = 0;
var statusMessage = "Ready";
var statusTimer = 0;

/**
 * Initialize UI system
 */
function init(options) {
    options = options || {};
    recordingUI = options.recordingIndicator;
    statusUI = options.statusText;
    momentCounterUI = options.momentCounter;

    global.print("🎨 UI Manager initialized");
    updateUI();
}

/**
 * Update recording status on UI
 */
function setRecordingActive(active) {
    recordingActive = active;
    updateUI();
}

/**
 * Show capturing in progress
 */
function showCapturing() {
    if (recordingUI) {
        recordingUI.text = "📸 CAPTURING MOMENT...";
    }
    global.print("📸 Capturing moment started");
}

/**
 * Show capturing with countdown
 */
function showCapturingCountdown(secondsRemaining) {
    if (recordingUI) {
        recordingUI.text = "📸 CAPTURING... " + Math.ceil(secondsRemaining) + "s";
    }
}

/**
 * Show moment saved successfully
 */
function showMomentSaved() {
    momentCount++;
    if (recordingUI) {
        recordingUI.text = "✅ MOMENT SAVED!";
    }
    if (momentCounterUI) {
        momentCounterUI.text = "Saved: " + momentCount;
    }

    // Return to recording after 2 seconds
    statusTimer = 2.0;

    global.print("✅ Moment saved successfully");
}

/**
 * Show capture feedback (legacy - kept for compatibility)
 */
function showCaptureFeedback() {
    showMomentSaved();
}

/**
 * Update status message
 */
function setStatus(message, duration) {
    statusMessage = message;
    statusTimer = duration || 2.0;
    updateUI();
}

/**
 * Update all UI elements
 */
function updateUI() {
    // Recording indicator - HIDDEN by default, only show during capture
    if (recordingUI) {
        // Don't show anything by default
        // Text will be set by showCapturing(), showCapturingCountdown(), showMomentSaved()
        // This function just ensures it stays hidden when not capturing
        if (!recordingActive && recordingUI.text.indexOf("CAPTURING") < 0 &&
            recordingUI.text.indexOf("SAVED") < 0) {
            recordingUI.text = "";  // Hide completely
        }
    }

    // Status text
    if (statusUI) {
        statusUI.text = statusMessage;
    }

    // Moment counter - only show if there are moments
    if (momentCounterUI) {
        if (momentCount > 0) {
            momentCounterUI.text = "Saved: " + momentCount;
        } else {
            momentCounterUI.text = "";  // Hide if no moments captured
        }
    }
}

/**
 * Update UI each frame
 */
function update(dt) {
    if (statusTimer > 0) {
        statusTimer -= dt;

        if (statusTimer <= 0) {
            // Timer expired - hide the UI
            statusMessage = "";
            if (recordingUI) {
                recordingUI.text = "";  // Clear recording indicator
            }
        }
    }

    updateUI();
}

/**
 * Show countdown timer
 */
function showCountdown(seconds) {
    setStatus(Math.ceil(seconds) + "s", 1.0);
}

/**
 * Show memory warning
 */
function showMemoryWarning(percentage) {
    setStatus("⚠️  " + percentage + "% Buffer", 2.0);
    global.print("⚠️  Buffer at " + percentage + "%");
}

/**
 * Show message
 */
function showMessage(message) {
    setStatus(message, 2.0);
}

/**
 * Hide UI
 */
function hideUI() {
    isUIVisible = false;
}

/**
 * Show UI
 */
function showUI() {
    isUIVisible = true;
}

/**
 * Get moment count
 */
function getMomentCount() {
    return momentCount;
}

/**
 * Reset moment count
 */
function resetMomentCount() {
    momentCount = 0;
    updateUI();
}

// Export module
UIManager.init = init;
UIManager.setRecordingActive = setRecordingActive;
UIManager.showCaptureFeedback = showCaptureFeedback;
UIManager.showCapturing = showCapturing;
UIManager.showCapturingCountdown = showCapturingCountdown;
UIManager.showMomentSaved = showMomentSaved;
UIManager.setStatus = setStatus;
UIManager.update = update;
UIManager.showCountdown = showCountdown;
UIManager.showMemoryWarning = showMemoryWarning;
UIManager.showMessage = showMessage;
UIManager.hideUI = hideUI;
UIManager.showUI = showUI;
UIManager.getMomentCount = getMomentCount;
UIManager.resetMomentCount = resetMomentCount;

module.exports = UIManager;
