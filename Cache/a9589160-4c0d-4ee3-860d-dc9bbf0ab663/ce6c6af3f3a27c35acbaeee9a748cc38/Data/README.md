/**
 * README - Gemini3Hacks AR Experience
 * 
 * An interactive AR application built for Snap Spectacles using Lens Studio
 */

# Gemini3Hacks - Interactive AR Experience

## Overview
This is a fun, interactive AR experience built with Lens Studio for Snap Spectacles. The app features:

- **Interactive Particles**: Tap the screen to create colorful particle effects
- **Scoring System**: Earn points by interacting with the experience
- **Combo System**: Build combos for bonus points
- **Smooth Animations**: Fluid transitions and visual feedback
- **Gesture Recognition**: Tap and double-tap controls

## Features

### 1. Gesture Controls
- **Single Tap**: Create particle burst effect and earn points
- **Double Tap**: Reset the scene
- **Touch Detection**: Real-time responsive input

### 2. Particle System
- Dynamic particle creation with physics
- Gravity simulation
- Color variation
- Automatic cleanup for performance
- Up to 100 active particles for smooth performance

### 3. Animation System
- Easing functions (linear, quad, inOut, pulse)
- Property animations (rotation, scale, alpha)
- Duration-based timing
- Completion callbacks

### 4. UI & Scoring
- Real-time score display
- Combo multiplier system
- Visual feedback for interactions
- Score persistence during session

## Project Structure

```
Assets/
├── Scripts/
│   ├── main.js                 # Main application controller
│   ├── Gestures.js            # Gesture recognition system
│   ├── AnimationController.js # Animation engine
│   ├── ParticleManager.js     # Particle effects system
│   ├── UIManager.js           # UI and scoring system
│   └── README.md              # This file
├── Scene.scene                # Main scene file
├── Render Target.renderTarget # Render texture configuration
├── Device Camera Texture      # Camera input
└── Echopark.hdr              # HDR environment map
```

## Getting Started

1. **Open in Lens Studio**: Launch the project file (Gemini3Hacks.esproj)
2. **Preview**: Use the preview panel to test the experience
3. **Deploy**: Build and publish to Snap Spectacles via Lens Studio

## Controls

- **Tap anywhere**: Create particles and gain points
- **Tap rapidly**: Build up combos for multiplied points
- **Double tap**: Reset everything for a fresh start

## Customization

### Modify Colors
Edit the `getRandomColor()` function in main.js to customize particle colors.

### Adjust Particle Physics
In ParticleManager.js, modify:
- `velocity`: Speed and direction of particles
- `gravity` (9.8): Adjust falling speed
- `lifetime`: How long particles persist

### Change Scoring
In UIManager.js:
- Base points: `scoreValue += points`
- Combo multiplier: `scoreValue += points * (comboValue - 1)`

### Animation Speed
In AnimationController.js:
- `animationSpeed` variable controls overall speed

## Performance Notes

- Optimized for Snap Spectacles hardware
- Maximum 100 concurrent particles
- Automatic particle cleanup
- Efficient update loops
- Memory-conscious implementation

## Future Enhancements

- [ ] Leaderboard system
- [ ] Different particle shapes
- [ ] Sound effects and haptic feedback
- [ ] Multiple difficulty levels
- [ ] Achievement system
- [ ] AR object interactions
- [ ] Eye-tracking features

## Support

For issues or improvements, refer to:
- Lens Studio Documentation: https://docs.snap.com/lens-studio
- JavaScript API Reference: Support/StudioLib.d.ts

---

**Happy creating! 🎨✨**
