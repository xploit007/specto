/**
 * Field Visualization Module
 * Visualizes the football field with yard markers and ball position
 */

var FieldViz = {};
var GameState = require("GameState.js");

var fieldDisplay = null;
var fieldVisible = true;

/**
 * Initialize field visualization
 */
function init(options) {
    options = options || {};
    fieldDisplay = options.fieldText;
    
    global.print("🏈 Field visualization initialized");
}

/**
 * Create ASCII field visualization
 */
function getFieldDisplay() {
    var downDist = GameState.getDownAndDistance();
    var yardLine = downDist.yardLine;
    var possession = downDist.possessionTeam;
    
    var text = "\n";
    text += "╔════════════════════════════════════════════════════════════╗\n";
    text += "║                   FOOTBALL FIELD                          ║\n";
    text += "║════════════════════════════════════════════════════════════║\n";
    text += "║  END ZONE                                      END ZONE   ║\n";
    text += "║                                                           ║\n";
    text += "║                  " + getYardLineMarkers() + "                  ║\n";
    text += "║                  " + getBallPosition(yardLine) + "                  ║\n";
    text += "║                  " + getDownMarkers(downDist.down) + "                  ║\n";
    text += "║                                                           ║\n";
    text += "║  Possession: " + possession + "  |  Distance to go: " + downDist.distance + " yards\n";
    text += "╚════════════════════════════════════════════════════════════╝";
    
    return text;
}

/**
 * Get yard line markers
 */
function getYardLineMarkers() {
    var markers = "10  20  30  40  50  40  30  20  10";
    return markers;
}

/**
 * Get ball position indicator
 */
function getBallPosition(yardLine) {
    var position = "";
    var ballPos = Math.round((yardLine / 100) * 38); // Scale to display width
    
    for (var i = 0; i < 38; i++) {
        if (i === ballPos) {
            position += "🏈";
        } else if (i % 4 === 0) {
            position += "│";
        } else {
            position += "─";
        }
    }
    
    return position;
}

/**
 * Get down indicators
 */
function getDownMarkers(down) {
    var markers = "";
    var circleSymbols = ["①", "②", "③", "④"];
    
    for (var i = 1; i <= 4; i++) {
        if (i <= down) {
            markers += circleSymbols[i - 1] + " ";
        } else {
            markers += "○ ";
        }
    }
    
    return markers.trim();
}

/**
 * Get first down progress
 */
function getFirstDownProgress(distance) {
    var progress = Math.round((distance / 10) * 10); // 0-100%
    var barLength = 20;
    var filled = Math.round((progress / 100) * barLength);
    
    var bar = "[";
    for (var i = 0; i < barLength; i++) {
        bar += i < filled ? "=" : "-";
    }
    bar += "]";
    
    return bar + " " + progress + "%";
}

/**
 * Update field display
 */
function update(dt) {
    if (fieldDisplay && fieldVisible) {
        fieldDisplay.setText(getFieldDisplay());
    }
}

/**
 * Show field
 */
function show() {
    fieldVisible = true;
}

/**
 * Hide field
 */
function hide() {
    fieldVisible = false;
}

/**
 * Toggle visibility
 */
function toggleVisibility() {
    fieldVisible = !fieldVisible;
}

// Export module
FieldViz.init = init;
FieldViz.update = update;
FieldViz.show = show;
FieldViz.hide = hide;
FieldViz.toggleVisibility = toggleVisibility;
FieldViz.getFieldDisplay = getFieldDisplay;

module.exports = FieldViz;
