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
 */
function getScoreboardText() {
    var home = GameState.getHomeTeam();
    var away = GameState.getAwayTeam();
    var gameData = GameState.getGameData();
    
    var text = "\n";
    text += "╔═══════════════════════════════╗\n";
    text += "║     SUPER BOWL LVIII          ║\n";
    text += "║═══════════════════════════════║\n";
    text += "║                               ║\n";
    text += "║  " + padString(away.name, 19) + "  ║\n";
    text += "║         " + away.score + " - " + home.score + "         ║\n";
    text += "║  " + padString(home.name, 19) + "  ║\n";
    text += "║                               ║\n";
    text += "║  Q" + gameData.quarter + " - " + GameState.getGameTimeDisplay() + "           ║\n";
    text += "╚═══════════════════════════════╝";
    
    return text;
}

/**
 * Create down and distance display
 * Shows: Down, distance, yard line, possession
 */
function getGameInfoText() {
    var downDist = GameState.getDownAndDistance();
    var possession = downDist.possessionTeam;
    
    var text = "\n";
    text += "┌─────────────────────────┐\n";
    text += "│   BALL POSITION         │\n";
    text += "├─────────────────────────┤\n";
    text += "│  " + possession + " Ball                │\n";
    text += "│  Down: " + downDist.down + "  Distance: " + downDist.distance + "  │\n";
    text += "│  Yard Line: " + downDist.yardLine + "          │\n";
    text += "└─────────────────────────┘";
    
    return text;
}

/**
 * Create play call display
 * Shows: Last play, upcoming play
 */
function getPlaycallText() {
    var gameData = GameState.getGameData();
    
    var text = "\n";
    text += "┌──────────────────────────────┐\n";
    text += "│ PLAY: " + truncateString(gameData.lastPlay, 21) + "│\n";
    text += "└──────────────────────────────┘";
    
    return text;
}

/**
 * Create stats display
 * Shows: Team statistics
 */
function getStatsText() {
    var homeStats = GameState.getHomeTeamStats();
    var awayStats = GameState.getAwayTeamStats();
    var home = GameState.getHomeTeam();
    var away = GameState.getAwayTeam();
    
    var text = "\n";
    text += "📊 " + away.shortName + " Stats        " + home.shortName + " Stats\n";
    text += "─────────────────────────────\n";
    text += "Pass: " + awayStats.completions + "/" + awayStats.passes + " (" + awayStats.yards + "y)  |  " + 
            homeStats.completions + "/" + homeStats.passes + " (" + homeStats.yards + "y)\n";
    text += "Rush: " + awayStats.rushAttempts + " att (" + awayStats.rushYards + "y)    |  " + 
            homeStats.rushAttempts + " att (" + homeStats.rushYards + "y)\n";
    text += "TD: " + awayStats.touchdowns + "  INT: " + awayStats.interceptions + "         |  " +
            "TD: " + homeStats.touchdowns + "  INT: " + homeStats.interceptions;
    
    return text;
}

/**
 * Update all overlay displays
 */
function update(dt) {
    animationTimer += dt;
    
    // Update scoreboard
    if (scoreboardUI) {
        scoreboardUI.setText(getScoreboardText());
    }
    
    // Update game info
    if (gameInfoUI) {
        gameInfoUI.setText(getGameInfoText());
    }
    
    // Update play call
    if (playcallUI) {
        playcallUI.setText(getPlaycallText());
    }
    
    // Update stats (less frequently)
    if (statsUI && animationTimer >= 2.0) {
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
    global.print("👁️  Overlay: " + (overlayVisible ? "VISIBLE" : "HIDDEN"));
}

/**
 * Show overlay
 */
function show() {
    overlayVisible = true;
}

/**
 * Hide overlay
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
GameOverlay.getScoreboardText = getScoreboardText;
GameOverlay.getGameInfoText = getGameInfoText;
GameOverlay.getPlaycallText = getPlaycallText;
GameOverlay.getStatsText = getStatsText;

module.exports = GameOverlay;
