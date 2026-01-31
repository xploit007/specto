/**
 * Voice ML Capture using VoiceMLModule
 * This uses real speech-to-text and can recognize ANY word including "capture"!
 *
 * Based on SnapDrobe implementation
 */

// @input Component.Text debugText {"label": "Debug Text (optional)", "hint": "Shows what was heard"}

var voiceMLModule = require("LensStudio:VoiceMLModule");
var MomentCapture = require("MomentCapture.js");

// Keywords that trigger capture
var CAPTURE_KEYWORDS = ["capture", "record", "save", "moment", "now"];

script.createEvent("OnStartEvent").bind(function() {
    global.print("🎤 VoiceML Module initializing...");

    var options = VoiceML.ListeningOptions.create();
    options.shouldReturnAsrTranscription = true;  // Get full transcription
    options.shouldReturnInterimAsrTranscription = true;  // Get partial results

    voiceMLModule.onListeningEnabled.add(function() {
        global.print("✅ VoiceML enabled - listening for commands...");
        global.print("   Say: CAPTURE, RECORD, SAVE, MOMENT, or NOW");

        voiceMLModule.startListening(options);
        voiceMLModule.onListeningUpdate.add(onListenUpdate);
    });
});

function onListenUpdate(eventData) {
    // Show interim transcription for debugging
    if (script.debugText && eventData.transcription) {
        script.debugText.text = "Heard: " + eventData.transcription;
    }

    // Only process final transcriptions
    if (eventData.isFinalTranscription) {
        var transcription = eventData.transcription.toLowerCase();

        global.print("🎤 Heard: \"" + eventData.transcription + "\"");

        // Check if any capture keyword was said
        for (var i = 0; i < CAPTURE_KEYWORDS.length; i++) {
            if (transcription.indexOf(CAPTURE_KEYWORDS[i]) >= 0) {
                global.print("📸 Capture keyword detected: " + CAPTURE_KEYWORDS[i]);

                // Trigger moment capture
                if (global.sports_captureMoment) {
                    global.sports_captureMoment();
                } else {
                    var moment = MomentCapture.captureMoment();
                    global.print("🎉 Moment captured: " + (moment ? "SUCCESS" : "FAILED"));
                }

                break;
            }
        }
    }
}

// Export for debugging
global.voiceML_addKeyword = function(keyword) {
    CAPTURE_KEYWORDS.push(keyword.toLowerCase());
    global.print("✅ Added keyword: " + keyword);
};

global.voiceML_listKeywords = function() {
    global.print("🎤 Capture keywords: " + CAPTURE_KEYWORDS.join(", "));
};
