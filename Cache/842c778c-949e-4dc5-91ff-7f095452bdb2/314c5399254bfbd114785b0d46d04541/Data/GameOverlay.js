/**
 * Game Overlay Display
 * Renders Super Bowl scoreboard and game information as AR overlay
 * Semi-transparent, positioned to not block the game view
 */

var GameOverlay = {};
var GameState = require("GameState.js");
var OverlayLayout = require("OverlayLayout.js");

var overlayVisible = true;
var scoreboardUI = null;
var gameInfoUI = null;
var playcallUI = null;
var statsUI = null;
var animationTimer = 0;

/**
 * Initialize overlay system
 * @param options - UI text components
 */
function init(options) {
    options = options || {};
    scoreboardUI = options.scoreboard;
    gameInfoUI = options.gameInfo;
    playcallUI = options.playcall;
    statsUI = options.stats;
    
    // Initialize layout with transparency settings
    OverlayLayout.init({
        scoreboardOpacity: 0.65,  // 65% opaque
        gameInfoOpacity: 0.65,
        statsOpacity: 0.55,       // 55% opaque - less intrusive
        fieldOpacity: 0.45,       // 45% opaque - very subtle
        minimalMode: false,
        compactMode: false
    });
    
    global.print("📺 Game Overlay initialized - TRANSPARENT MODE");
    global.print("⚠️  Overlay positioned at edges - Does NOT block game view");
}

/**
 * Create scoreboard display
 * Shows: Team names, scores, quarter, time
 * Positioned: TOP LEFT (doesn't block center view)
 */
function getScoreboardText() {
    var home = GameState.getHomeTeam();
    var away = GameState.getAwayTeam();
    var gameData = GameState.getGameData();
    
    // Compact scoreboard for corner placement
    var text = "\n┌──────────────────┐\n";
    text += "│ SUPER BOWL LVIII │\n";
    text += "├──────────────────┤\n";
    text += "│ " + padString(away.shortName, 4) + " " + away.score + " - " + home.score + " " + padString(home.shortName, 4) + " │\n";
    text += "│ Q" + gameData.quarter + " " + GameState.getGameTimeDisplay() + "      │\n";
    text += "└──────────────────┘";
    
    return text;
}

/**
 * Create down and distance display
 * Shows: Down, distance, yard line, possession
 * Positioned: TOP RIGHT (doesn't block center view)
 */
function getGameInfoText() {
    var downDist = GameState.getDownAndDistance();
    var possession = downDist.possessionTeam;
    
    var text = "\n┌─────────────────┐\n";
    text += "│ BALL POSITION   │\n";
    text += "├─────────────────┤\n";
    text += "│ " + possession + " Ball        │\n";
    text += "│ Down " + downDist.down + "  Dist " + downDist.distance + " │\n";
    text += "│ Yard: " + downDist.yardLine + "       │\n";
    text += "└─────────────────┘";
    
    return text;
}

/**
 * Create play call display
 * Shows: Last play, upcoming play
 * Positioned: BOTTOM CENTER (subtle, doesn't interfere)
 */
function getPlaycallText() {
    var gameData = GameState.getGameData();
    
    var text = "\n┌──────────────────────────────┐\n";
    text += "│ " + truncateString(gameData.lastPlay, 28) + " │\n";
    text += "└──────────────────────────────┘";
    
    return text;
}

/**
 * Create stats display
 * Shows: Team statistics
 * Positioned: BOTTOM LEFT (minimal, compact)
 * ONLY SHOWN in full mode (hidden in minimal mode)
 */
function getStatsText() {
    // Check if should hide in minimal mode
    if (OverlayLayout.shouldHideComponent("stats")) {
        return "";
    }
    
    var homeStats = GameState.getHomeTeamStats();
    var awayStats = GameState.getAwayTeamStats();
    var home = GameState.getHomeTeam();
    var away = GameState.getAwayTeam();
    
    var text = "\n📊 STATS\n";
    text += "─────────────────────\n";
    text += away.shortName + ": " + awayStats.completions + "/" + awayStats.passes + " pass\n";
    text += home.shortName + ": " + homeStats.completions + "/" + homeStats.passes + " pass";
    
    return text;
}

/**
 * Update all overlay displays
 */
function update(dt) {
    animationTimer += dt;
    
    if (!overlayVisible) return;
    
    // Update scoreboard (TOP LEFT)
    if (scoreboardUI) {
        scoreboardUI.setText(getScoreboardText());
    }
    
    // Update game info (TOP RIGHT)
    if (gameInfoUI && !OverlayLayout.shouldHideComponent("gameInfo")) {
        gameInfoUI.setText(getGameInfoText());
    }
    
    // Update play call (BOTTOM CENTER)
    if (playcallUI && !OverlayLayout.shouldHideComponent("playcall")) {
        playcallUI.setText(getPlaycallText());
    }
    
    // Update stats less frequently (BOTTOM LEFT)
    if (statsUI && animationTimer >= 2.0 && !OverlayLayout.shouldHideComponent("stats")) {
        statsUI.setText(getStatsText());
        animationTimer = 0;
    }
    
    // Update game clock
    GameState.updateGameClock(dt);
}

/**
 * Toggle overlay visibility
 */
function toggleVisibility() {
    overlayVisible = !overlayVisible;
    global.print("👁️  Overlay: " + (overlayVisible ? "VISIBLE (transparent)" : "HIDDEN"));
}

/**
 * Show overlay
 */
function show() {
    overlayVisible = true;
}

/**
 * Hide overlay (completely hides - see game without overlay)
 */
function hide() {
    overlayVisible = false;
}

/**
 * Check if overlay is visible
 */
function isVisible() {
    return overlayVisible;
}

/**
 * Toggle minimal mode (score only)
 */
function toggleMinimalMode() {
    OverlayLayout.toggleMinimalMode();
}

/**
 * Toggle compact mode (smaller text)
 */
function toggleCompactMode() {
    OverlayLayout.toggleCompactMode();
}

/**
 * Increase overlay opacity (less transparent)
 */
function increaseOpacity() {
    var current = OverlayLayout.getLayoutConfig().scoreboardOpacity;
    OverlayLayout.setScoreboardOpacity(current + 0.1);
    OverlayLayout.setGameInfoOpacity(current + 0.1);
    global.print("📈 Overlay opacity increased");
}

/**
 * Decrease overlay opacity (more transparent)
 */
function decreaseOpacity() {
    var current = OverlayLayout.getLayoutConfig().scoreboardOpacity;
    OverlayLayout.setScoreboardOpacity(current - 0.1);
    OverlayLayout.setGameInfoOpacity(current - 0.1);
    global.print("📉 Overlay opacity decreased");
}

/**
 * Helper: Pad string to length
 */
function padString(str, length) {
    if (str.length >= length) {
        return str.substring(0, length);
    }
    var padding = Math.floor((length - str.length) / 2);
    var rightPad = length - str.length - padding;
    return repeatString(" ", padding) + str + repeatString(" ", rightPad);
}

/**
 * Helper: Truncate string
 */
function truncateString(str, length) {
    if (str.length > length) {
        return str.substring(0, length - 3) + "...";
    }
    return str;
}

/**
 * Helper: Repeat string
 */
function repeatString(str, count) {
    var result = "";
    for (var i = 0; i < count; i++) {
        result += str;
    }
    return result;
}

// Export module
GameOverlay.init = init;
GameOverlay.update = update;
GameOverlay.toggleVisibility = toggleVisibility;
GameOverlay.show = show;
GameOverlay.hide = hide;
GameOverlay.isVisible = isVisible;
GameOverlay.toggleMinimalMode = toggleMinimalMode;
GameOverlay.toggleCompactMode = toggleCompactMode;
GameOverlay.increaseOpacity = increaseOpacity;
GameOverlay.decreaseOpacity = decreaseOpacity;
GameOverlay.getScoreboardText = getScoreboardText;
GameOverlay.getGameInfoText = getGameInfoText;
GameOverlay.getPlaycallText = getPlaycallText;
GameOverlay.getStatsText = getStatsText;

module.exports = GameOverlay;
