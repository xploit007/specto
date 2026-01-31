/**
 * Animation Controller Module
 * Handles object animations, rotations, scales, and transitions
 */

var AnimationController = {};

var animations = [];
var animationSpeed = 2.0;

function init() {
    global.print("✓ Animation controller initialized");
}

function createAnimation(target, options) {
    var animation = {
        target: target,
        startTime: script.getDeltaTime && script.getDeltaTime() || 0,
        duration: options.duration || 1.0,
        startValue: options.startValue || 0,
        endValue: options.endValue || 1.0,
        property: options.property || "rotation",
        easing: options.easing || easeLinear,
        onComplete: options.onComplete || function() {},
        isActive: true
    };
    
    animations.push(animation);
    return animation;
}

function update(dt) {
    // Update all active animations
    for (var i = animations.length - 1; i >= 0; i--) {
        var anim = animations[i];
        if (!anim.isActive) {
            animations.splice(i, 1);
            continue;
        }
        
        anim.startTime += dt;
        var progress = Math.min(anim.startTime / anim.duration, 1.0);
        
        // Apply easing
        var easedProgress = anim.easing(progress);
        
        // Interpolate value
        var value = anim.startValue + (anim.endValue - anim.startValue) * easedProgress;
        
        // Update target
        applyPropertyValue(anim.target, anim.property, value);
        
        // Check if animation complete
        if (progress >= 1.0) {
            anim.isActive = false;
            anim.onComplete();
        }
    }
}

function applyPropertyValue(target, property, value) {
    if (property === "rotation") {
        if (target.transform) {
            target.transform.rotate(new quat().fromEuler(value, value * 0.5, 0));
        }
    } else if (property === "scale") {
        if (target.transform) {
            target.transform.setLocalScale(new vec3(value, value, value));
        }
    } else if (property === "alpha") {
        if (target.getRenderComponent) {
            var render = target.getRenderComponent();
            if (render) {
                render.getMaterial(0).setVariable("Alpha", value);
            }
        }
    }
}

// Easing functions
function easeLinear(t) {
    return t;
}

function easeInQuad(t) {
    return t * t;
}

function easeOutQuad(t) {
    return t * (2 - t);
}

function easeInOutQuad(t) {
    return t < 0.5 ? 2 * t * t : -1 + (4 - 2 * t) * t;
}

function easePulse(t) {
    return Math.sin(t * Math.PI * 2) * 0.5 + 0.5;
}

// Export module
AnimationController.init = init;
AnimationController.createAnimation = createAnimation;
AnimationController.update = update;
AnimationController.easing = {
    linear: easeLinear,
    inQuad: easeInQuad,
    outQuad: easeOutQuad,
    inOutQuad: easeInOutQuad,
    pulse: easePulse
};

module.exports = AnimationController;
