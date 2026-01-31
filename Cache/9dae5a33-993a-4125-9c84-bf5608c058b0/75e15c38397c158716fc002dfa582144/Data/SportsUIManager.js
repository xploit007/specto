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
 * Show capture feedback (flash, animation)
 */
function showCaptureFeedback() {
    statusMessage = "✓ MOMENT CAPTURED";
    momentCount++;
    statusTimer = 1.0; // Show message for 1 second
    
    updateUI();
    
    global.print("📸 Showing capture feedback");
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
    // Recording indicator
    if (recordingUI) {
        if (recordingActive) {
            recordingUI.setText("🔴 RECORDING");
            // Could also change color/opacity
        } else {
            recordingUI.setText("⚪ READY");
        }
    }
    
    // Status text
    if (statusUI) {
        statusUI.setText(statusMessage);
    }
    
    // Moment counter
    if (momentCounterUI) {
        momentCounterUI.setText("Moments: " + momentCount);
    }
}

/**
 * Update UI each frame
 */
function update(dt) {
    if (statusTimer > 0) {
        statusTimer -= dt;
        
        if (statusTimer <= 0) {
            statusMessage = recordingActive ? "🔴 RECORDING" : "Ready";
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
