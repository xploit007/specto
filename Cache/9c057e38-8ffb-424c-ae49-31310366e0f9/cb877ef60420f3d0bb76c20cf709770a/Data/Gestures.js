/**
 * Gesture Handler Module
 * Manages tap, swipe, and other user interactions
 */

var Gestures = {};

// Gesture event handlers
var tapHandlers = [];
var doubleTapHandlers = [];
var swipeHandlers = [];

var lastTapTime = 0;
var tapThreshold = 0.3; // seconds

function onTap(callback) {
    tapHandlers.push(callback);
    return { remove: function() { 
        tapHandlers = tapHandlers.filter(h => h !== callback);
    }};
}

function onDoubleTap(callback) {
    doubleTapHandlers.push(callback);
    return { remove: function() {
        doubleTapHandlers = doubleTapHandlers.filter(h => h !== callback);
    }};
}

function onSwipe(callback) {
    swipeHandlers.push(callback);
    return { remove: function() {
        swipeHandlers = swipeHandlers.filter(h => h !== callback);
    }};
}

function init() {
    // Setup touch event listeners
    setupTouchEvents();
    global.print("✓ Gesture system initialized");
}

function setupTouchEvents() {
    // Create a touch event listener for the scene
    var touchEvent = script.createEvent("TouchEvent");
    
    touchEvent.bind(function(eventData) {
        if (eventData.getTouchPhase() == "TouchPhase.Began") {
            handleTap(eventData);
        }
    });
}

function handleTap(eventData) {
    var now = getTime();
    
    // Check for double tap
    if (now - lastTapTime < tapThreshold) {
        // Double tap detected
        doubleTapHandlers.forEach(function(handler) {
            handler(eventData);
        });
    } else {
        // Single tap
        tapHandlers.forEach(function(handler) {
            handler(eventData);
        });
    }
    
    lastTapTime = now;
}

function getTime() {
    return getContext().getDeltaTime();
}

// Export module
Gestures.onTap = onTap;
Gestures.onDoubleTap = onDoubleTap;
Gestures.onSwipe = onSwipe;
Gestures.init = init;

module.exports = Gestures;
