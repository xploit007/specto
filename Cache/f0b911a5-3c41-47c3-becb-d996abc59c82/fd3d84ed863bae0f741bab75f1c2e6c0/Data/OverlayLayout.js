/**
 * Overlay Positioning and Transparency Manager
 * Ensures game overlay doesn't block the view of the actual game
 */

var OverlayLayout = {};

var layoutConfig = {
    // Opacity settings (0.0 = invisible, 1.0 = opaque)
    scoreboardOpacity: 0.7,      // Slightly transparent
    gameInfoOpacity: 0.7,
    statsOpacity: 0.6,           // More transparent for stats
    fieldOpacity: 0.5,           // Very transparent for field
    
    // Positioning (corners and edges)
    scoreboardPosition: "TOP_LEFT",      // Top-left corner
    gameInfoPosition: "TOP_RIGHT",       // Top-right corner
    statsPosition: "BOTTOM_LEFT",        // Bottom-left corner
    fieldPosition: "BOTTOM_RIGHT",       // Bottom-right corner
    
    // Sizes (percentage of screen)
    scoreboardWidth: 30,
    gameInfoWidth: 30,
    statsWidth: 40,
    fieldWidth: 100,                     // Full width
    
    // Minimal mode (show only critical info)
    minimalMode: false,
    compactMode: false
};

/**
 * Initialize layout configuration
 */
function init(options) {
    if (options) {
        for (var key in options) {
            if (layoutConfig.hasOwnProperty(key)) {
                layoutConfig[key] = options[key];
            }
        }
    }
    
    global.print("📐 Overlay layout initialized");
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

module.exports = OverlayLayout;
