/**
 * Input Handler Module
 * Manages button clicks, voice commands, and gesture controls
 */

var InputHandler = {};
var MomentCapture = require("MomentCapture.js");

var captureButtonCallbacks = [];
var voiceCommandCallbacks = [];
var isListeningForVoice = false;

/**
 * Initialize input handling
 */
function init(options) {
    options = options || {};
    
    setupButtonEvents();
    setupVoiceCommands();
    
    global.print("🎮 Input handler initialized");
}

/**
 * Setup physical button event handlers
 */
function setupButtonEvents() {
    // Spectacles hardware button input
    // Spectacles use physical action buttons, not touch events
    try {
        var inputEvent = script.createEvent("InputEvent");
        if (inputEvent) {
            inputEvent.bind(function(evt) {
                // Handle Spectacles button input
                if (evt.getButton) {
                    var button = evt.getButton();
                    // Spectacles primary action button
                    if (button === "Button.One" || button === "Button.Right") {
                        onActionButtonPressed();
                    }
                }
            });
            global.print("🔘 Spectacles button input configured");
        }
    } catch(e) {
        global.print("⚠️  Button input events not available");
    }
}

/**
 * Setup voice command recognition
 */
function setupVoiceCommands() {
    try {
        // Voice recognition event
        var voiceEvent = script.createEvent("SpeechRecognitionEvent");

        if (voiceEvent) {
            voiceEvent.bind(function(eventData) {
                var command = eventData.getRecognizedSpeech();
                if (command) {
                    onVoiceCommand(command);
                }
            });

            isListeningForVoice = true;
            global.print("🎤 Voice recognition enabled");
        } else {
            global.print("⚠️  Voice recognition not available on this platform");
        }
    } catch (e) {
        global.print("⚠️  Voice recognition setup failed (script context not available)");
    }
}

/**
 * Handle action button press
 * This is the primary way to capture moments
 */
function onActionButtonPressed() {
    global.print("🔘 Action button pressed!");
    
    // Trigger moment capture
    var moment = MomentCapture.captureMoment();
    
    if (moment) {
        // Trigger callbacks
        captureButtonCallbacks.forEach(function(callback) {
            callback(moment);
        });
    }
}

/**
 * Handle voice commands
 */
function onVoiceCommand(command) {
    command = command.toLowerCase().trim();
    
    global.print("🎤 Voice command: " + command);
    
    if (command.includes("capture") || command.includes("moment") || command.includes("save")) {
        onActionButtonPressed();
    } else if (command.includes("record") || command.includes("start")) {
        MomentCapture.startRecording();
    } else if (command.includes("stop")) {
        MomentCapture.stopRecording();
    } else if (command.includes("share")) {
        var moment = MomentCapture.captureMoment();
        if (moment) {
            MomentCapture.shareMoment(moment, "snapchat");
        }
    } else if (command.includes("delete") || command.includes("clear")) {
        MomentCapture.clearBuffer();
    }
    
    // Trigger callbacks
    voiceCommandCallbacks.forEach(function(callback) {
        callback(command);
    });
}

/**
 * Register callback for capture button
 */
function onCapture(callback) {
    captureButtonCallbacks.push(callback);
    return {
        remove: function() {
            captureButtonCallbacks = captureButtonCallbacks.filter(function(cb) {
                return cb !== callback;
            });
        }
    };
}

/**
 * Register callback for voice commands
 */
function onVoiceCommand_Callback(callback) {
    voiceCommandCallbacks.push(callback);
    return {
        remove: function() {
            voiceCommandCallbacks = voiceCommandCallbacks.filter(function(cb) {
                return cb !== callback;
            });
        }
    };
}

/**
 * Check if voice is available
 */
function isVoiceAvailable() {
    return isListeningForVoice;
}

// Export module
InputHandler.init = init;
InputHandler.onCapture = onCapture;
InputHandler.onVoiceCommand = onVoiceCommand_Callback;
InputHandler.isVoiceAvailable = isVoiceAvailable;

module.exports = InputHandler;
