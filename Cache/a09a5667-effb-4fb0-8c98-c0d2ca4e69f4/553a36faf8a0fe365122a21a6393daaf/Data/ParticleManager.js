/**
 * Particle Manager Module
 * Handles particle effects and visual feedback
 */

var ParticleManager = {};

var particles = [];
var maxParticles = 100;

function init() {
    global.print("✓ Particle system initialized");
}

function createParticle(options) {
    var particle = {
        position: options.position || new vec3(0, 0, 0),
        velocity: options.velocity || new vec3((Math.random() - 0.5) * 2, Math.random(), (Math.random() - 0.5) * 2),
        color: options.color || new vec3(1, 1, 1),
        size: options.size || 0.1,
        lifetime: options.lifetime || 2.0,
        age: 0,
        isAlive: true
    };
    
    return particle;
}

function emit(options) {
    if (particles.length >= maxParticles) {
        return;
    }
    
    var particle = createParticle(options);
    particles.push(particle);
    return particle;
}

function emitBurst(position, count, options) {
    var emitted = 0;
    for (var i = 0; i < count; i++) {
        if (particles.length >= maxParticles) break;
        
        var opts = {
            position: position,
            lifetime: options.lifetime || 1.5,
            color: options.color || new vec3(Math.random(), Math.random(), Math.random())
        };
        
        emit(opts);
        emitted++;
    }
    return emitted;
}

function update(dt) {
    // Update all particles
    for (var i = particles.length - 1; i >= 0; i--) {
        var p = particles[i];
        
        // Update particle
        p.age += dt;
        p.position = new vec3(
            p.position.x + p.velocity.x * dt,
            p.position.y + p.velocity.y * dt,
            p.position.z + p.velocity.z * dt
        );
        
        // Apply gravity
        p.velocity.y -= 9.8 * dt;
        
        // Check if particle is dead
        if (p.age >= p.lifetime) {
            p.isAlive = false;
            particles.splice(i, 1);
        }
    }
}

function getAlpha(particle) {
    var progress = particle.age / particle.lifetime;
    if (progress < 0.2) {
        return progress / 0.2; // Fade in
    } else if (progress > 0.8) {
        return 1.0 - (progress - 0.8) / 0.2; // Fade out
    }
    return 1.0; // Full opacity in middle
}

function clear() {
    particles = [];
}

function getParticleCount() {
    return particles.length;
}

function pruneDeadParticles() {
    particles = particles.filter(function(p) {
        return p.isAlive && p.age < p.lifetime;
    });
}

function getParticles() {
    return particles;
}

// Export module
ParticleManager.init = init;
ParticleManager.emit = emit;
ParticleManager.emitBurst = emitBurst;
ParticleManager.update = update;
ParticleManager.clear = clear;
ParticleManager.getParticleCount = getParticleCount;
ParticleManager.pruneDeadParticles = pruneDeadParticles;
ParticleManager.getParticles = getParticles;
ParticleManager.getAlpha = getAlpha;

module.exports = ParticleManager;
