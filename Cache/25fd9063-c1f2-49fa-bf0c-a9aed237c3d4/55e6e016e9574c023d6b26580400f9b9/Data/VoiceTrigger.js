/**
 * Voice Trigger Behavior
 * Called when voice keyword is detected
 */

// This script is triggered by the Keyword Detection component
// When the keyword is spoken, this runs and captures a moment

function onTrigger() {
    global.print("🎤 VOICE COMMAND DETECTED!");

    // Call the global capture function
    if (global.sports_captureMoment) {
        global.sports_captureMoment();
    } else {
        global.print("❌ Capture function not available");
    }
}

// Export trigger
script.api.onTrigger = onTrigger;
