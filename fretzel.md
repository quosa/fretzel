# Guitar Fretboard Note Trainer — iOS App Requirements

## Project Overview
Native iOS app to help musicians learn note positions on the guitar fretboard by displaying notes on a musical staff and requiring the user to tap the correct string/fret position.

## Target User
Musicians (especially guitarists) who can read music notation but need to improve their speed translating staff notation to fretboard positions.

## Core Features (MVP)

### 1. Musical Staff Display
- Display a 5‑line treble clef staff
- Show a single random note on the staff
- Note range: E2 (low E open) to E5 (high E, 12th fret)
- Clear, readable notation with proper notehead rendering

### 2. Interactive Fretboard
- Visual representation of the guitar neck
- 6 strings (standard tuning: E–A–D–G–B–E, low to high)
- 12 frets displayed (0–12, where 0 is open string)
- Clear fret markers at positions 3, 5, 7, 9, 12
- Tappable areas for each string–fret combination

### 3. Game Logic
- Generate a random note within the configured range
- Accept user tap on the fretboard
- Validate if tapped position matches the displayed note
- Handle multiple correct answers (same note can appear on different strings)
- Immediate visual feedback on correctness

### 4. Feedback System
- Correct: green highlight on tapped position; brief delay, then new note
- Incorrect: red highlight on tapped position; optionally show correct position(s)
- Simple score counter showing consecutive correct answers (streak)

### 5. Basic Settings
- Toggle to show/hide note names on the staff
- Option to limit practice to specific strings (e.g., high E and B only)
- Option to limit fret range (e.g., first position: frets 0–5)

## Technical Requirements

### Platform
- iOS 16.0+
- iPhone and iPad support
- Portrait primary; landscape optional

### Architecture
- SwiftUI for all UI components
- MVVM pattern (Model–View–ViewModel)
- No external dependencies (pure Swift/SwiftUI)

## Key Components

### Models
- `Note`: musical note (pitch, octave, staff position)
- `FretPosition`: fretboard position (string number, fret number)
- `GameState`: game state (playing, correct, incorrect)

### Views
- `ContentView`: main container
- `StaffView`: musical staff and current note
- `FretboardView`: interactive fretboard
- `ScoreView`: current streak/score

### ViewModel
- `GameViewModel`: manages game logic, note generation, and validation

## Staff Rendering
- Use SwiftUI `Canvas` or `Shape` for staff lines
- Draw noteheads as circles/ellipses at correct vertical positions
- Include treble clef (SF Symbol or custom drawing)
- Scale appropriately for different screen sizes

## Fretboard Rendering
- Grid layout with clear string and fret delineation
- Fret markers (dots) at standard positions
- Color‑coded feedback (green/red) on tap
- String labels (E–A–D–G–B–E) visible
- Fret numbers visible (0–12)

## Note‑to‑Fretboard Mapping Logic

### Standard Tuning Reference
- String 6 (low E): E2
- String 5 (A): A2
- String 4 (D): D3
- String 3 (G): G3
- String 2 (B): B3
- String 1 (high E): E4

- Each fret raises the pitch by one semitone.

### Validation Requirements
- Accept any valid fretboard position for the displayed note
- Example: note `A3` can be played on:
	- String 5, fret 0 (open A)
	- String 6, fret 5
	- String 4, fret 7
	- String 3, fret 2

## UI/UX Requirements

### Layout
- Top 1/3: musical staff with current note
- Middle 2/3: interactive fretboard
- Bottom bar: score/streak counter and settings button

### Visual Design
- Clean, minimal interface
- High contrast for readability
- Large, easy‑to‑tap fret targets (minimum 44 pt)
- Professional music notation appearance

### Interaction Flow
- App launches with first random note displayed
- User taps a fret position
- App validates and shows feedback (green/red highlight)
- Brief delay (0.5–1.0 s)
- New random note appears
- Repeat

## Future Enhancements (Not MVP)
- Bass clef support
- Alternative tunings
- Timed mode (how many correct in 60 seconds)
- Progress tracking and statistics
- Practice specific scales or note sets
- Sound playback of notes
- Difficulty levels

## Success Criteria
- User can launch and immediately start practicing
- Clear, accurate note display on staff
- Reliable tap detection on fretboard
- Correct validation of all possible note positions
- Smooth, responsive user experience

## Development Approach
1. Set up Xcode project with SwiftUI
2. Build data models (`Note`, `FretPosition`)
3. Create static fretboard UI
4. Create static staff UI with a test note
5. Implement note‑to‑position mapping logic
6. Add tap handling and validation
7. Implement random note generation
8. Add feedback animations
9. Add score tracking
10. Add basic settings
11. Polish and test