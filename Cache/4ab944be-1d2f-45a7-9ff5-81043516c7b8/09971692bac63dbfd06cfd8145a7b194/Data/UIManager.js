/**
 * UI Manager Module
 * Handles all on-screen visual feedback and score display
 */

var UIManager = {};

var scoreText = null;
var comboText = null;
var scoreValue = 0;
var comboValue = 0;
var comboTimeout = 2.0;
var comboTimer = 0;

function init(options) {
    options = options || {};
    scoreText = options.scoreText;
    comboText = options.comboText;
    
    global.print("✓ UI Manager initialized");
}

function updateScore(points) {
    scoreValue += points;
    
    // Increase combo
    if (comboTimer > 0) {
        comboValue++;
    } else {
        comboValue = 1;
    }
    comboTimer = comboTimeout;
    
    // Bonus for combos
    if (comboValue > 1) {
        scoreValue += points * (comboValue - 1);
    }
    
    updateDisplay();
}

function updateDisplay() {
    if (scoreText) {
        scoreText.setText("Score: " + scoreValue);
    }
    
    if (comboText && comboValue > 1) {
        comboText.setText("Combo x" + comboValue);
    }
}

function update(dt) {
    comboTimer -= dt;
    if (comboTimer <= 0) {
        comboValue = 0;
    }
}

function resetScore() {
    scoreValue = 0;
    comboValue = 0;
    comboTimer = 0;
    updateDisplay();
}

function getScore() {
    return scoreValue;
}

function getCombo() {
    return comboValue;
}

// Export module
UIManager.init = init;
UIManager.updateScore = updateScore;
UIManager.update = update;
UIManager.resetScore = resetScore;
UIManager.getScore = getScore;
UIManager.getCombo = getCombo;

module.exports = UIManager;
