/**
 * Gemini3Hacks - Interactive AR Experience
 * A fun, interactive Lens Studio application for Snap Spectacles
 */

// @input Component.Transform cameraTransform
// @input Component.Transform sceneRoot
// @input Component.Camera camera

// Import modules
var Gestures = require("Gestures.js");
var AnimationController = require("AnimationController.js");
var ParticleManager = require("ParticleManager.js");

// Global state
var gameState = {
    isActive: true,
    score: 0,
    particleCount: 0,
    maxParticles: 100
};

// Initialize the scene
function initialize() {
    global.print("🎯 Initializing AR Experience...");
    
    // Initialize gesture detection
    Gestures.init();
    
    // Initialize animation system
    AnimationController.init();
    
    // Initialize particle system
    ParticleManager.init();
    
    // Setup tap detection
    setupTapHandling();
    
    global.print("✅ AR Experience Ready!");
}

function setupTapHandling() {
    // Detect tap gestures
    var tapEvent = Gestures.onTap(function() {
        createParticleEffect();
        gameState.score += 10;
        global.print("Score: " + gameState.score);
    });
    
    // Double tap for reset
    var doubleTapEvent = Gestures.onDoubleTap(function() {
        resetScene();
    });
}

function createParticleEffect() {
    if (gameState.particleCount < gameState.maxParticles) {
        ParticleManager.emit({
            position: vec3.zero(),
            color: getRandomColor(),
            lifetime: 1.5
        });
        gameState.particleCount++;
    }
}

function getRandomColor() {
    var colors = [
        new vec3(1, 0, 0),      // Red
        new vec3(0, 1, 0),      // Green
        new vec3(0, 0, 1),      // Blue
        new vec3(1, 1, 0),      // Yellow
        new vec3(1, 0, 1),      // Magenta
        new vec3(0, 1, 1)       // Cyan
    ];
    return colors[Math.floor(Math.random() * colors.length)];
}

function resetScene() {
    global.print("🔄 Resetting scene...");
    gameState.score = 0;
    gameState.particleCount = 0;
    ParticleManager.clear();
}

function update(dt) {
    if (!gameState.isActive) return;
    
    // Update animations
    AnimationController.update(dt);
    
    // Update particles
    ParticleManager.update(dt);
    
    // Cleanup dead particles
    if (gameState.particleCount > gameState.maxParticles) {
        ParticleManager.pruneDeadParticles();
    }
}

// Main update loop
script.createEvent("UpdateEvent").bind(function(eventData) {
    var dt = eventData.getDeltaTime();
    update(dt);
});

// Initialize on script start
initialize();
