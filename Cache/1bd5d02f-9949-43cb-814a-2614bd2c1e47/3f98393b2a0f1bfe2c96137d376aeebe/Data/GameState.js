/**
 * Game State Manager
 * Tracks Super Bowl game data, scores, time, and play information
 */

var GameState = {};

var gameData = {
    isLive: true,
    sport: "NFL",
    event: "SUPER BOWL LVIII",
    
    // Teams
    homeTeam: {
        name: "Kansas City Chiefs",
        shortName: "KC",
        score: 19,
        logo: "🦅",
        color: "#E31828",
        possesion: false
    },
    
    awayTeam: {
        name: "San Francisco 49ers",
        shortName: "SF",
        score: 19,
        logo: "🌉",
        color: "#AA0000",
        possesion: true
    },
    
    // Game clock
    quarter: 4,
    timeRemaining: 95, // seconds
    isGameTime: true,
    
    // Down and distance
    down: 1,
    distance: 10,
    yardLine: 35,
    possessionTeam: "SF",
    
    // Play info
    lastPlay: "Incomplete Pass - Safety Valve Receiver",
    nextPlay: null,
    
    // Stats
    homeStats: {
        passes: 18,
        completions: 12,
        yards: 156,
        touchdowns: 2,
        interceptions: 0,
        rushAttempts: 8,
        rushYards: 42
    },
    
    awayStats: {
        passes: 16,
        completions: 11,
        yards: 142,
        touchdowns: 2,
        interceptions: 1,
        rushAttempts: 12,
        rushYards: 58
    }
};

/**
 * Initialize game state with custom data
 */
function init(customData) {
    if (customData) {
        for (var key in customData) {
            if (customData.hasOwnProperty(key)) {
                gameData[key] = customData[key];
            }
        }
    }
    
    global.print("🏈 Game State initialized: " + gameData.event);
}

/**
 * Update game clock
 */
function updateGameClock(dt) {
    if (gameData.isGameTime) {
        gameData.timeRemaining -= dt;
        
        if (gameData.timeRemaining <= 0) {
            gameData.timeRemaining = 0;
            gameData.isGameTime = false;
            global.print("⏰ Quarter ended!");
        }
    }
}

/**
 * Format time for display (MM:SS)
 */
function formatTime(seconds) {
    var mins = Math.floor(seconds / 60);
    var secs = Math.floor(seconds % 60);
    var minStr = mins < 10 ? "0" + mins : mins;
    var secStr = secs < 10 ? "0" + secs : secs;
    return minStr + ":" + secStr;
}

/**
 * Get formatted game time
 */
function getGameTimeDisplay() {
    return formatTime(gameData.timeRemaining);
}

/**
 * Update score
 */
function updateScore(teamName, points) {
    if (teamName === "home") {
        gameData.homeTeam.score = points;
    } else if (teamName === "away") {
        gameData.awayTeam.score = points;
    }
}

/**
 * Update down and distance
 */
function updateDownAndDistance(down, distance, yardLine) {
    gameData.down = down;
    gameData.distance = distance;
    gameData.yardLine = yardLine;
}

/**
 * Update possession
 */
function updatePossession(teamName) {
    gameData.homeTeam.possesion = (teamName === "home");
    gameData.awayTeam.possesion = (teamName === "away");
    gameData.possessionTeam = teamName === "home" ? gameData.homeTeam.shortName : gameData.awayTeam.shortName;
}

/**
 * Update last play
 */
function setLastPlay(playDescription) {
    gameData.lastPlay = playDescription;
    global.print("📢 Play: " + playDescription);
}

/**
 * Advance to next down
 */
function advanceDown() {
    gameData.down++;
    if (gameData.down > 4) {
        gameData.down = 1;
        gameData.distance = 10;
        updatePossession(gameData.possessionTeam === "KC" ? "SF" : "KC");
        global.print("📍 Turnover on downs!");
    }
}

/**
 * Touchdown!
 */
function touchdown(teamName) {
    if (teamName === "home") {
        gameData.homeTeam.score += 6;
    } else {
        gameData.awayTeam.score += 6;
    }
    global.print("🏈 TOUCHDOWN! " + (teamName === "home" ? gameData.homeTeam.name : gameData.awayTeam.name));
}

/**
 * Field goal
 */
function fieldGoal(teamName, distance) {
    distance = distance || 45;
    if (teamName === "home") {
        gameData.homeTeam.score += 3;
    } else {
        gameData.awayTeam.score += 3;
    }
    global.print("🎯 FIELD GOAL! " + distance + " yarder");
}

/**
 * Get home team
 */
function getHomeTeam() {
    return gameData.homeTeam;
}

/**
 * Get away team
 */
function getAwayTeam() {
    return gameData.awayTeam;
}

/**
 * Get game data
 */
function getGameData() {
    return gameData;
}

/**
 * Get down and distance info
 */
function getDownAndDistance() {
    return {
        down: gameData.down,
        distance: gameData.distance,
        yardLine: gameData.yardLine,
        possessionTeam: gameData.possessionTeam
    };
}

/**
 * Get home team stats
 */
function getHomeTeamStats() {
    return gameData.homeStats;
}

/**
 * Get away team stats
 */
function getAwayTeamStats() {
    return gameData.awayStats;
}

/**
 * Update team stats
 */
function updateTeamStats(teamName, statName, value) {
    var stats = teamName === "home" ? gameData.homeStats : gameData.awayStats;
    if (stats.hasOwnProperty(statName)) {
        stats[statName] = value;
    }
}

/**
 * Get game status string
 */
function getGameStatusString() {
    return gameData.event + " | Q" + gameData.quarter + " " + getGameTimeDisplay();
}

// Export module
GameState.init = init;
GameState.updateGameClock = updateGameClock;
GameState.formatTime = formatTime;
GameState.getGameTimeDisplay = getGameTimeDisplay;
GameState.updateScore = updateScore;
GameState.updateDownAndDistance = updateDownAndDistance;
GameState.updatePossession = updatePossession;
GameState.setLastPlay = setLastPlay;
GameState.advanceDown = advanceDown;
GameState.touchdown = touchdown;
GameState.fieldGoal = fieldGoal;
GameState.getHomeTeam = getHomeTeam;
GameState.getAwayTeam = getAwayTeam;
GameState.getGameData = getGameData;
GameState.getDownAndDistance = getDownAndDistance;
GameState.getHomeTeamStats = getHomeTeamStats;
GameState.getAwayTeamStats = getAwayTeamStats;
GameState.updateTeamStats = updateTeamStats;
GameState.getGameStatusString = getGameStatusString;

module.exports = GameState;
