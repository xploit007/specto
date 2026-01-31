# Super Bowl Game Overlay Module Documentation

## Overview

The game overlay system displays live Super Bowl LVIII information directly on the Spectacles AR display, including:
- Real-time scoreboard with team scores
- Down and distance information
- Yard line position and ball location
- Play-by-play commentary
- Team statistics (passing, rushing, touchdowns)
- Field visualization with ball position

## Components

### GameState.js
Core game data management module that tracks:
- Team information (names, logos, scores)
- Game clock and quarter information
- Down and distance
- Current possession
- Team statistics
- Play descriptions

### GameOverlay.js
AR overlay renderer that displays:
- Live scoreboard (Super Bowl LVIII)
- Down/distance/yard line information
- Last play description
- Team statistics
- Formatted text overlays

### FieldViz.js
Visual field representation showing:
- 100-yard field with end zones
- Yard line markers (10, 20, 30, etc.)
- Ball position indicator
- Down indicators (1st, 2nd, 3rd, 4th)
- First down progress bar

## Default Super Bowl LVIII Game State

**Teams:**
- **Home Team**: Kansas City Chiefs (KC)
  - Score: 19
  - Stats: 12/18 passing (156 yards), 8 rush attempts (42 yards)
  
- **Away Team**: San Francisco 49ers (SF)
  - Score: 19
  - Stats: 11/16 passing (142 yards), 12 rush attempts (58 yards)

**Game Status:**
- Quarter: 4
- Time Remaining: 95 seconds (1:35)
- Down: 1st
- Distance: 10 yards
- Yard Line: 35
- Possession: SF (49ers)

## Usage Examples

### Update Game Score
```javascript
// Chiefs score a touchdown
GameState.touchdown("home");
// Score becomes 25

// 49ers kick a field goal
GameState.fieldGoal("away", 48);
// Score becomes 22
```

### Update Play Information
```javascript
// Set down and distance
GameState.updateDownAndDistance(2, 8, 42);

// Change possession
GameState.updatePossession("home");

// Set last play description
GameState.setLastPlay("Mahomes 22yd pass to Kelce");
```

### Advance the Game
```javascript
// Move to next down
GameState.advanceDown();
// If 4th down, automatically turns over

// Update team statistics
GameState.updateTeamStats("home", "yards", 200);
```

### Toggle Display Elements
```javascript
// Hide/show game overlay
GameOverlay.toggleVisibility();

// Hide/show field visualization
FieldViz.toggleVisibility();

// Check if overlay is visible
if (GameOverlay.isVisible()) {
    // overlay is shown
}
```

### Get Game Information
```javascript
// Get formatted game status
var status = GameState.getGameStatusString();
// Returns: "SUPER BOWL LVIII | Q4 1:35"

// Get down and distance info
var downDist = GameState.getDownAndDistance();
// Returns: {down: 1, distance: 10, yardLine: 35, possessionTeam: "SF"}

// Get team stats
var homeStats = GameState.getHomeTeamStats();
// Returns: {passes: 18, completions: 12, yards: 156, ...}
```

## Display Layouts

### Scoreboard Display
```
╔═══════════════════════════════╗
║     SUPER BOWL LVIII          ║
║═══════════════════════════════║
║                               ║
║  San Francisco 49ers          ║
║         19 - 19               ║
║  Kansas City Chiefs           ║
║                               ║
║  Q4 - 1:35                    ║
╚═══════════════════════════════╝
```

### Down & Distance Display
```
┌─────────────────────────┐
│   BALL POSITION         │
├─────────────────────────┤
│  SF Ball                │
│  Down: 1  Distance: 10  │
│  Yard Line: 35          │
└─────────────────────────┘
```

### Field Visualization
```
╔════════════════════════════════════════════════════════════╗
║                   FOOTBALL FIELD                          ║
║════════════════════════════════════════════════════════════║
║  END ZONE                                      END ZONE   ║
║                                                           ║
║                  10  20  30  40  50  40  30  20  10       ║
║                  ──│──│──│──│──🏈──│──│──│──│──           ║
║                  ①  ②  ③  ④                              ║
║                                                           ║
║  Possession: SF  |  Distance to go: 10 yards             ║
╚════════════════════════════════════════════════════════════╝
```

### Team Statistics Display
```
📊 SF Stats        KC Stats
─────────────────────────────
Pass: 11/16 (142y) | 12/18 (156y)
Rush: 12 att (58y) | 8 att (42y)
TD: 2  INT: 1      | TD: 2  INT: 0
```

## Game Flow Example

### Typical Drive Sequence
```javascript
// 1st and 10 at SF 35
GameState.updateDownAndDistance(1, 10, 35);
GameState.setLastPlay("Mahomes hands off to CEH");

// After 2 yard gain
GameState.updateDownAndDistance(2, 8, 37);
GameState.setLastPlay("CEH rush for 2 yards");

// Incomplete pass
GameState.advanceDown(); // Now 3rd and 8
GameState.setLastPlay("Mahomes pass incomplete");

// Incomplete again
GameState.advanceDown(); // Now 4th and 8
GameState.setLastPlay("Mahomes sacked for 3 yard loss");

// Turnover on downs
GameState.advanceDown(); // Automatic turnover
GameState.updatePossession("away"); // SF gets ball
GameState.setLastPlay("Turnover on downs!");
```

## Real-time Updates

The overlay automatically updates:
- **Every Frame**: Game clock decrements
- **Every Play**: Down, distance, yard line update
- **Every Score**: Team scores update
- **Continuous**: Statistics tracking

## Customization

### Change Team Information
```javascript
GameState.init({
    homeTeam: {
        name: "Your Team",
        shortName: "YT",
        score: 0,
        logo: "🏆"
    },
    awayTeam: {
        name: "Opponent",
        shortName: "OPP",
        score: 0,
        logo: "🎯"
    }
});
```

### Adjust Game Time
```javascript
GameState.init({
    quarter: 2,
    timeRemaining: 420 // 7 minutes
});
```

### Modify Display Format
Edit `GameOverlay.js` functions:
- `getScoreboardText()` - Scoreboard layout
- `getGameInfoText()` - Down/distance layout
- `getPlaycallText()` - Play description
- `getStatsText()` - Statistics layout

## Integration with Moment Capture

When capturing a moment, the game context is preserved:
```javascript
var moment = MomentCapture.captureMoment();
// moment includes current game state when saved
```

This allows for later review with full game context.

## Performance Notes

- **Overlay Updates**: Every frame (60 Hz)
- **Stats Updates**: Every 2 seconds
- **Clock Updates**: Every frame
- **Memory Impact**: Minimal (text-based display)

## API Reference

### GameState Functions
```javascript
GameState.init(options)                    // Initialize with custom data
GameState.updateGameClock(dt)             // Update clock (called each frame)
GameState.getGameTimeDisplay()            // Get formatted time (MM:SS)
GameState.updateScore(teamName, points)   // Update team score
GameState.updateDownAndDistance(d, dist, yl) // Update down info
GameState.updatePossession(teamName)      // Change possession
GameState.setLastPlay(description)        // Set play description
GameState.advanceDown()                   // Move to next down
GameState.touchdown(teamName)             // Score 6 points
GameState.fieldGoal(teamName, distance)   // Score 3 points
GameState.getHomeTeam()                   // Get home team object
GameState.getAwayTeam()                   // Get away team object
GameState.getGameData()                   // Get full game data
GameState.getDownAndDistance()            // Get down/dist info
GameState.getHomeTeamStats()              // Get home team stats
GameState.getAwayTeamStats()              // Get away team stats
GameState.updateTeamStats(team, stat, val) // Update specific stat
GameState.getGameStatusString()           // Get status text
```

### GameOverlay Functions
```javascript
GameOverlay.init(options)                 // Initialize with UI components
GameOverlay.update(dt)                    // Update all displays
GameOverlay.toggleVisibility()            // Show/hide overlay
GameOverlay.show()                        // Show overlay
GameOverlay.hide()                        // Hide overlay
GameOverlay.isVisible()                   // Check visibility
GameOverlay.getScoreboardText()           // Get scoreboard display
GameOverlay.getGameInfoText()             // Get down/distance display
GameOverlay.getPlaycallText()             // Get play description
GameOverlay.getStatsText()                // Get statistics display
```

### FieldViz Functions
```javascript
FieldViz.init(options)                    // Initialize with field display
FieldViz.update(dt)                       // Update field visualization
FieldViz.show()                           // Show field
FieldViz.hide()                           // Hide field
FieldViz.toggleVisibility()               // Toggle visibility
FieldViz.getFieldDisplay()                // Get field visualization text
```

## Console Commands (Global Functions)

```javascript
// Scoring
sports_touchdown("home")                  // Home team TD (+6)
sports_fieldGoal("away", 48)              // Away team FG (+3)
sports_updateScore("home", 25)            // Set exact score

// Game Progress
sports_advanceDown()                      // Next down
sports_setPlay("Description of play")     // Set last play

// Display Controls
sports_toggleOverlay()                    // Hide/show scoreboard
sports_toggleField()                      // Hide/show field

// Recording
sports_startRecording()                   // Start video capture
sports_stopRecording()                    // Stop video capture
sports_captureMoment()                    // Capture 30-second moment
sports_printStats()                       // Print game statistics
```

## Future Enhancements

- [ ] Real-time data integration from ESPN/NFL API
- [ ] Automatic play detection and scoring updates
- [ ] Multiple camera angles with instant replay
- [ ] Player tracking and highlight identification
- [ ] Heat maps showing field position concentrations
- [ ] AI-powered play analysis
- [ ] Crowd noise intensity tracking
- [ ] Stadium atmosphere visualization

---

**Enjoy the Super Bowl! 🏈🏆**
