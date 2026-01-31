/**
 * Overlay Positioning and Transparency Manager
 * Ensures game overlay doesn't block the view of the actual game
 *
 * SPECTACLES OPTIMIZATIONS:
 * - Lower default opacity for AR passthrough
 * - Optimized positioning for Spectacles FOV
 * - Adaptive text sizing for Spectacles display
 */

var OverlayLayout = {};

// Detect if running on Spectacles
var isSpectacles = false;

var layoutConfig = {
    // Opacity settings (0.0 = invisible, 1.0 = opaque)
    // Spectacles use lower opacity for better AR transparency
    scoreboardOpacity: isSpectacles ? 0.5 : 0.7,
    gameInfoOpacity: isSpectacles ? 0.5 : 0.7,
    statsOpacity: isSpectacles ? 0.4 : 0.6,
    fieldOpacity: isSpectacles ? 0.3 : 0.5,

    // Positioning (corners and edges)
    // Spectacles FOV is different from mobile/web
    scoreboardPosition: "TOP_LEFT",
    gameInfoPosition: "TOP_RIGHT",
    statsPosition: "BOTTOM_LEFT",
    fieldPosition: "BOTTOM_RIGHT",

    // Sizes (percentage of screen)
    // Spectacles have limited FOV, so use smaller overlays
    scoreboardWidth: isSpectacles ? 25 : 30,
    gameInfoWidth: isSpectacles ? 25 : 30,
    statsWidth: isSpectacles ? 35 : 40,
    fieldWidth: 100,

    // Spectacles-specific settings
    spectaclesMode: isSpectacles,
    adaptiveOpacity: true,       // Auto-adjust based on ambient light
    edgePadding: isSpectacles ? 15 : 10,  // More padding on Spectacles

    // Minimal mode (show only critical info)
    minimalMode: false,
    compactMode: false
};

/**
 * Initialize layout configuration
 */
function init(options) {
    // Detect Spectacles platform
    detectSpectacles();

    if (options) {
        for (var key in options) {
            if (layoutConfig.hasOwnProperty(key)) {
                layoutConfig[key] = options[key];
            }
        }
    }

    global.print("📐 Overlay layout initialized");
    if (isSpectacles) {
        global.print("   Platform: Spectacles (optimized AR display)");
        global.print("   Opacity reduced for AR transparency");
    } else {
        global.print("   Platform: Generic (standard display)");
    }
}

/**
 * Detect if running on Spectacles
 */
function detectSpectacles() {
    try {
        // Check for Spectacles-specific APIs
        if (global.deviceInfoSystem) {
            var deviceModel = global.deviceInfoSystem.deviceModel || "";
            isSpectacles = deviceModel.toLowerCase().indexOf("spectacles") >= 0;
        }

        // Update config if Spectacles detected
        if (isSpectacles) {
            layoutConfig.spectaclesMode = true;
            layoutConfig.scoreboardOpacity = 0.5;
            layoutConfig.gameInfoOpacity = 0.5;
            layoutConfig.statsOpacity = 0.4;
            layoutConfig.fieldOpacity = 0.3;
            layoutConfig.scoreboardWidth = 25;
            layoutConfig.gameInfoWidth = 25;
            layoutConfig.statsWidth = 35;
            layoutConfig.edgePadding = 15;
        }
    } catch (e) {
        // Not on Spectacles
        isSpectacles = false;
    }
}

/**
 * Set scoreboard opacity (0.0 - 1.0)
 */
function setScoreboardOpacity(opacity) {
    layoutConfig.scoreboardOpacity = Math.max(0, Math.min(1, opacity));
    global.print("📊 Scoreboard opacity: " + (layoutConfig.scoreboardOpacity * 100).toFixed(0) + "%");
}

/**
 * Set game info opacity
 */
function setGameInfoOpacity(opacity) {
    layoutConfig.gameInfoOpacity = Math.max(0, Math.min(1, opacity));
}

/**
 * Set stats opacity
 */
function setStatsOpacity(opacity) {
    layoutConfig.statsOpacity = Math.max(0, Math.min(1, opacity));
}

/**
 * Set field opacity
 */
function setFieldOpacity(opacity) {
    layoutConfig.fieldOpacity = Math.max(0, Math.min(1, opacity));
}

/**
 * Get CSS/Unity opacity value for component
 */
function getOpacityForComponent(componentName) {
    switch(componentName) {
        case "scoreboard":
            return layoutConfig.scoreboardOpacity;
        case "gameInfo":
            return layoutConfig.gameInfoOpacity;
        case "stats":
            return layoutConfig.statsOpacity;
        case "field":
            return layoutConfig.fieldOpacity;
        default:
            return 0.7;
    }
}

/**
 * Toggle minimal mode (only essential info)
 */
function toggleMinimalMode() {
    layoutConfig.minimalMode = !layoutConfig.minimalMode;
    
    if (layoutConfig.minimalMode) {
        // In minimal mode, only show scoreboard at lower opacity
        setScoreboardOpacity(0.5);
        setGameInfoOpacity(0.3);
        setStatsOpacity(0);
        global.print("🔍 Minimal mode ON - Shows only score");
    } else {
        // Restore full mode
        setScoreboardOpacity(0.7);
        setGameInfoOpacity(0.7);
        setStatsOpacity(0.6);
        global.print("🔍 Minimal mode OFF - Full display");
    }
}

/**
 * Toggle compact mode (smaller text, condensed layout)
 */
function toggleCompactMode() {
    layoutConfig.compactMode = !layoutConfig.compactMode;
    global.print("📦 Compact mode: " + (layoutConfig.compactMode ? "ON" : "OFF"));
}

/**
 * Get position string (for positioning hints)
 */
function getPositionHint(componentName) {
    switch(componentName) {
        case "scoreboard":
            return layoutConfig.scoreboardPosition;
        case "gameInfo":
            return layoutConfig.gameInfoPosition;
        case "stats":
            return layoutConfig.statsPosition;
        case "field":
            return layoutConfig.fieldPosition;
        default:
            return "TOP_LEFT";
    }
}

/**
 * Get layout recommendations (for UI positioning)
 */
function getLayoutRecommendations() {
    return {
        scoreboard: {
            position: "top-left",
            opacity: layoutConfig.scoreboardOpacity,
            width: layoutConfig.scoreboardWidth + "%",
            margin: "10px",
            hideInMinimalMode: false
        },
        gameInfo: {
            position: "top-right",
            opacity: layoutConfig.gameInfoOpacity,
            width: layoutConfig.gameInfoWidth + "%",
            margin: "10px",
            hideInMinimalMode: layoutConfig.minimalMode
        },
        stats: {
            position: "bottom-left",
            opacity: layoutConfig.statsOpacity,
            width: layoutConfig.statsWidth + "%",
            margin: "10px",
            hideInMinimalMode: layoutConfig.minimalMode
        },
        field: {
            position: "bottom",
            opacity: layoutConfig.fieldOpacity,
            width: layoutConfig.fieldWidth + "%",
            margin: "10px",
            hideInMinimalMode: layoutConfig.minimalMode
        }
    };
}

/**
 * Get current layout config
 */
function getLayoutConfig() {
    return layoutConfig;
}

/**
 * Check if component should be hidden (minimal mode)
 */
function shouldHideComponent(componentName) {
    if (!layoutConfig.minimalMode) {
        return false;
    }
    
    // In minimal mode, only show scoreboard
    return componentName !== "scoreboard";
}

/**
 * Get display hint text
 */
function getDisplayHint() {
    var hint = "Overlay: ";
    if (layoutConfig.spectaclesMode) {
        hint += "SPECTACLES AR | ";
    }
    if (layoutConfig.minimalMode) {
        hint += "MINIMAL (score only)";
    } else if (layoutConfig.compactMode) {
        hint += "COMPACT";
    } else {
        hint += "FULL";
    }
    hint += " | Opacity: " + (layoutConfig.scoreboardOpacity * 100).toFixed(0) + "%";
    return hint;
}

/**
 * Get Spectacles-optimized text size
 * Spectacles display requires specific sizing for readability
 */
function getSpectaclesTextSize(componentType) {
    if (!isSpectacles) {
        return 1.0;  // Normal size for non-Spectacles
    }

    // Spectacles text size multipliers
    switch (componentType) {
        case "scoreboard":
            return 0.9;  // Slightly smaller for Spectacles
        case "gameInfo":
            return 0.85;
        case "stats":
            return 0.8;
        case "field":
            return 0.75;
        default:
            return 0.85;
    }
}

/**
 * Check if running on Spectacles
 */
function isSpectaclesMode() {
    return isSpectacles;
}

/**
 * Enable Spectacles optimizations manually
 */
function enableSpectaclesMode(enable) {
    isSpectacles = enable;
    if (enable) {
        detectSpectacles();
    }
    global.print("📱 Spectacles mode: " + (enable ? "ENABLED" : "DISABLED"));
}

// Export module
OverlayLayout.init = init;
OverlayLayout.setScoreboardOpacity = setScoreboardOpacity;
OverlayLayout.setGameInfoOpacity = setGameInfoOpacity;
OverlayLayout.setStatsOpacity = setStatsOpacity;
OverlayLayout.setFieldOpacity = setFieldOpacity;
OverlayLayout.getOpacityForComponent = getOpacityForComponent;
OverlayLayout.toggleMinimalMode = toggleMinimalMode;
OverlayLayout.toggleCompactMode = toggleCompactMode;
OverlayLayout.getPositionHint = getPositionHint;
OverlayLayout.getLayoutRecommendations = getLayoutRecommendations;
OverlayLayout.getLayoutConfig = getLayoutConfig;
OverlayLayout.shouldHideComponent = shouldHideComponent;
OverlayLayout.getDisplayHint = getDisplayHint;
OverlayLayout.getSpectaclesTextSize = getSpectaclesTextSize;
OverlayLayout.isSpectaclesMode = isSpectaclesMode;
OverlayLayout.enableSpectaclesMode = enableSpectaclesMode;

module.exports = OverlayLayout;
