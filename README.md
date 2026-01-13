# Fretzel - Guitar Fretboard Note Trainer

A native iOS app to help musicians learn note positions on the guitar fretboard by displaying notes on a musical staff and requiring the user to tap the correct string/fret position.

## Project Structure

```
FretzelApp/
├── FretzelApp.swift          # Main app entry point
├── Info.plist               # App configuration
├── Models/
│   ├── Note.swift           # Musical note representation
│   ├── FretPosition.swift   # Fretboard position and mapping logic
│   └── GameState.swift      # Game state and settings
├── ViewModels/
│   └── GameViewModel.swift  # Game logic and state management
└── Views/
    ├── ContentView.swift    # Main container view
    ├── StaffView.swift      # Musical staff with treble clef
    ├── FretboardView.swift  # Interactive fretboard grid
    ├── ScoreView.swift      # Streak counter and settings button
    └── SettingsView.swift   # Practice settings and options
```

## Setting Up in Xcode

1. **Create a new Xcode project:**
   - Open Xcode
   - File → New → Project
   - Select "iOS" → "App"
   - Product Name: `FretzelApp`
   - Interface: SwiftUI
   - Language: Swift
   - Minimum deployment: iOS 16.0

2. **Add the source files:**
   - Delete the default `ContentView.swift` and `FretzelAppApp.swift` files
   - Drag the `FretzelApp` folder contents into your Xcode project
   - Make sure "Copy items if needed" is checked
   - Ensure proper folder structure is maintained

3. **Configure the project:**
   - Select your project in the navigator
   - Under "General" → "Deployment Info"
   - Set minimum deployment target to iOS 16.0
   - Set supported orientations to Portrait (primary)

4. **Build and run:**
   - Select a simulator or connected device
   - Press Cmd+R to build and run

## Features Implemented (MVP)

### ✅ Musical Staff Display
- 5-line treble clef staff with proper rendering
- Random note generation (E2 to E5 range)
- Treble clef symbol
- Ledger lines for notes outside the staff
- Optional note names display
- Sharp symbol rendering

### ✅ Interactive Fretboard
- 6 strings in standard tuning (E-A-D-G-B-E)
- 12 frets (0-12, where 0 is open string)
- Fret markers at positions 3, 5, 7, 9, 12
- Tappable areas for each string-fret combination
- String labels and fret numbers

### ✅ Game Logic
- Random note generation within configured range
- Tap validation for correct/incorrect answers
- Multiple correct answer handling (same note, different positions)
- Immediate visual feedback (green for correct, red for incorrect)
- Automatic progression to next note after correct answer

### ✅ Feedback System
- Green highlight on correct tap
- Red highlight on incorrect tap
- Optional display of all correct positions on error
- Streak counter tracking consecutive correct answers
- Brief delay between rounds for feedback visibility

### ✅ Settings & Practice Options
- Toggle to show/hide note names
- Toggle to show/hide correct positions on errors
- String selection (practice specific strings)
- Fret range configuration (e.g., first position: frets 0-5)
- Practice presets:
  - First Position (frets 0-5)
  - High Strings Only (E & B)
  - Low Strings Only (E, A, D)
- Reset game functionality

## Technical Architecture

- **Framework:** SwiftUI (pure Swift, no external dependencies)
- **Pattern:** MVVM (Model-View-ViewModel)
- **Minimum iOS:** 16.0
- **Devices:** iPhone and iPad support
- **Orientation:** Portrait primary

## How to Use

1. Launch the app - a random note appears on the staff
2. Tap the correct position on the fretboard
3. Green = correct! The app shows a new note after a brief delay
4. Red = incorrect. Optionally see correct positions highlighted
5. Track your streak in the bottom score bar
6. Tap the gear icon to customize practice settings

## Future Enhancements (Not Yet Implemented)

- Bass clef support
- Alternative tunings (Drop D, Open G, etc.)
- Timed mode (speed challenges)
- Progress tracking and statistics
- Practice specific scales or note sets
- Sound playback of notes
- Difficulty levels
- Chord recognition mode

## Code Highlights

### Note-to-Fretboard Mapping
The `FretboardMapper` class handles the complex logic of:
- Converting fret positions to musical notes
- Finding all valid positions for a given note
- Generating random notes within practice constraints

### Intelligent Staff Rendering
The `StaffView` uses SwiftUI Canvas to:
- Draw staff lines and treble clef
- Calculate vertical note positions based on pitch
- Automatically add ledger lines for notes outside the staff
- Render sharp symbols when needed

### Responsive Feedback
The game provides immediate visual feedback with:
- Color-coded highlights (green/red)
- Smooth animations
- Configurable feedback duration
- Smart handling of multiple correct answers

## License

This is a personal project created as a guitar learning tool.

---

Built with SwiftUI • Designed for musicians • Made with ☕
