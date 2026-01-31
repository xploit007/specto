# Non-Intrusive Overlay Controls

The game overlay is now **fully transparent and positioned at the edges** so it doesn't block your view of the actual game.

## 🎬 Overlay Design

### Layout Strategy
- **TOP LEFT**: Scoreboard (score, quarter, time) - 65% opacity
- **TOP RIGHT**: Ball position (down, distance, yard line) - 65% opacity  
- **BOTTOM CENTER**: Play description - 55% opacity
- **BOTTOM LEFT**: Team stats - 55% opacity (hidden in minimal mode)

### Visual Principle
All overlay elements are **semi-transparent** and positioned at the **edges/corners** of your vision, leaving the **center clear** for watching the actual game.

---

## 🎮 Control Commands

### Toggle Overlay Completely
```javascript
sports_hideOverlay()        // Remove all overlay - clear view
sports_showOverlay()        // Show overlay with all info
sports_toggleOverlay()      // Quick toggle
```

### Adjust Transparency
```javascript
sports_increaseOpacity()    // Make overlay less transparent (more visible)
sports_decreaseOpacity()    // Make overlay more transparent (less intrusive)
```

### Display Modes
```javascript
sports_minimalMode()        // Show ONLY score (most minimal)
                           // Hides: stats, detailed info
                           // Shows: Score + Time only

sports_compactMode()        // Condensed layout (smaller text)

sports_toggleField()        // Hide/show field visualization
```

---

## 📊 What's Shown in Each Mode

### FULL MODE (Default)
✓ Scoreboard (TOP LEFT)
✓ Down/Distance/Yard Line (TOP RIGHT)
✓ Play Description (BOTTOM CENTER)
✓ Team Stats (BOTTOM LEFT)
⚠️ Most visual information

### MINIMAL MODE
✓ Scoreboard ONLY (TOP LEFT)
✓ Quarter and Time
✗ Everything else hidden
⚠️ Cleanest view of the game

### COMPACT MODE
✓ All info (like FULL)
✗ Smaller text, tighter layout
⚠️ Less space usage

---

## 💡 Recommended Usage

### During Intense Plays
```javascript
sports_hideOverlay()        // Remove overlay to see action clearly
```

### During Timeouts/Commercial Breaks
```javascript
sports_showOverlay()        // Show full stats and info
sports_increaseOpacity()    // Make more visible
```

### Quick Score Check
```javascript
sports_minimalMode()        // Just show score
```

### After a Big Play
```javascript
sports_increaseOpacity()    // Make overlay more visible temporarily
// Wait a few seconds...
sports_decreaseOpacity()    // Return to subtle display
```

---

## 🎯 Opacity Levels

Current defaults (can be adjusted):

| Component | Opacity | Transparency | Purpose |
|-----------|---------|--------------|---------|
| Scoreboard | 65% | 35% | Primary info, semi-transparent |
| Game Info | 65% | 35% | Down/Distance, semi-transparent |
| Play Info | 55% | 45% | Descriptions, more transparent |
| Stats | 55% | 45% | Extra data, most transparent |
| Field Viz | 45% | 55% | Visualization, very subtle |

---

## 📍 Corner Positioning Reference

```
TOP LEFT                          TOP RIGHT
╔─────────┐                      ┌─────────╗
│Scoreboard                       Game Info│
│                                         │
│                                         │
│                                         │
│ MAIN GAME VIEW (CENTER - CLEAR) │
│                                         │
│                                         │
│                                         │
│ Stats                     Play Call    │
└─────────┘                      ┌─────────┘
BOTTOM LEFT                    BOTTOM CENTER
```

---

## 🔧 Fine-Tuning Opacity

```javascript
// For detailed stat viewing
sports_increaseOpacity()     // 75% opacity
sports_increaseOpacity()     // 85% opacity

// For clean game viewing  
sports_decreaseOpacity()     // 55% opacity
sports_decreaseOpacity()     // 45% opacity
sports_decreaseOpacity()     // 35% opacity
```

---

## ⚡ Quick Commands Summary

| Task | Command |
|------|---------|
| See only score | `sports_minimalMode()` |
| Remove overlay | `sports_hideOverlay()` |
| Show everything | `sports_showOverlay()` |
| More visible | `sports_increaseOpacity()` |
| Less intrusive | `sports_decreaseOpacity()` |
| Smaller text | `sports_compactMode()` |
| Capture moment | `sports_captureMoment()` |

---

## 🎬 Example Game Flow

```javascript
// Kickoff - clean view
sports_hideOverlay()

// 1st quarter - show score
sports_minimalMode()

// Red zone - show everything
sports_showOverlay()
sports_increaseOpacity()

// Big play coming - clear view
sports_hideOverlay()

// Capture moment
sports_captureMoment()

// Replay - show stats
sports_increaseOpacity()
sports_increaseOpacity()
```

---

## 📝 Notes

- Overlay updates in real-time
- Clock counts down automatically
- All overlay elements respect transparency settings
- Positioning optimized for AR viewing angle on Spectacles
- Frame rate: ~60 FPS for smooth overlay updates

---

**Focus on the game. Overlay stays out of the way. 🏈👀**
