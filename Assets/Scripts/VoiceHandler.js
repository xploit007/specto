/**
 * Voice Command Handler for Spectacles
 * Connects to VoiceML component to trigger moment capture
 */

// @input Component.MLComponent voiceMLComponent {"label": "Voice ML Component"}
// @input ScriptComponent mainScript {"label": "Main Script (with global.sports_captureMoment)"}

var MomentCapture = require("MomentCapture.js");

script.voiceMLComponent.onLoadingFinished = function() {
    global.print("🎤 Voice ML Component loaded and ready");
};

// Listen for voice command detection
script.voiceMLComponent.onRunningFinished = function() {
    global.print("================================");
    global.print("🎤 VOICE COMMAND DETECTED!");

    // Get the recognized command
    var output = script.voiceMLComponent.getOutput("command");
    if (output) {
        global.print("   Command: " + output);

        // Trigger moment capture
        global.print("📸 Triggering moment capture from voice!");
        if (global.sports_captureMoment) {
            global.sports_captureMoment();
        } else {
            // Direct call if global not set
            var moment = MomentCapture.captureMoment();
            global.print("🎉 Moment captured: " + (moment ? "SUCCESS" : "FAILED"));
        }
    }
    global.print("================================");
};

global.print("🎤 Voice Handler initialized - Waiting for voice commands...");
