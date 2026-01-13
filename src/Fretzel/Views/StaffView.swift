//
//  StaffView.swift
//  Guitar Fretboard Note Trainer
//

import SwiftUI

struct StaffView: View {
    let note: Note
    let showNoteName: Bool

    var body: some View {
        VStack(spacing: 8) {
            Text("Find this note:")
                .font(.headline)
                .foregroundColor(.secondary)

            ZStack {
                // Staff lines
                Canvas { context, size in
                    let staffHeight = size.height * 0.35
                    let lineSpacing = staffHeight / 4
                    let staffTop = (size.height - staffHeight) / 2

                    // Draw 5 staff lines
                    for i in 0..<5 {
                        let y = staffTop + (lineSpacing * CGFloat(i))
                        var path = Path()
                        path.move(to: CGPoint(x: 0, y: y))
                        path.addLine(to: CGPoint(x: size.width, y: y))
                        context.stroke(path, with: .color(.primary), lineWidth: 2)
                    }
                }
                .frame(height: 200)

                // Treble clef symbol aligned to G (2nd line from bottom)
                Canvas { context, size in
                    // Recreate staff geometry to position the clef accurately
                    let staffHeight = size.height * 0.35
                    let lineSpacing = staffHeight / 4
                    let staffTop = (size.height - staffHeight) / 2

                    // G4 line is the 2nd line from the bottom: index 3 from top
                    let g4LineY = staffTop + (lineSpacing * 3)

                    // Make the clef larger and scale with staff
                    let clefSize = lineSpacing * 8.5
                    let clef = Text("𝄞").font(.system(size: clefSize))

                    // Place clef near the left side of the staff
                    let clefX: CGFloat = 32
                    // Nudge upward so the spiral wraps the G line visually
                    let clefYOffset = -lineSpacing * 1.30
                    context.draw(clef, at: CGPoint(x: clefX, y: g4LineY + clefYOffset), anchor: .center)
                }
                .frame(height: 200)

                // Note rendering
                NoteheadView(note: note, showNoteName: showNoteName)
                    .frame(width: 200, height: 200)
                    .offset(x: 30)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 220)
            .padding(.horizontal)
        }
        .padding(.vertical)
    }
}

struct NoteheadView: View {
    let note: Note
    let showNoteName: Bool

    var body: some View {
        Canvas { context, size in
            // Staff lines are in the middle of the canvas
            // Leave room above and below for ledger lines
            let staffHeight = size.height * 0.35  // Use middle 35% for staff
            let lineSpacing = staffHeight / 4     // 5 lines = 4 spaces
            let staffTop = (size.height - staffHeight) / 2

            // Calculate vertical position based on note
            // E4 (bottom line of treble clef) is the reference point
            let e4Position = staffTop + staffHeight  // E4 is on the bottom line
            let stepsFromE4 = calculateStepsFromE4(note: note)
            let verticalOffset = e4Position - (CGFloat(stepsFromE4) * lineSpacing / 2)
            let centerX = size.width / 2

            print("📝 Staff: Note=\(note.displayName) MIDI=\(note.midiNumber) steps=\(stepsFromE4) Y=\(verticalOffset) needsLedger=\(needsLedgerLines(for: note))")

            // Draw ledger lines if needed
            if needsLedgerLines(for: note) {
                drawLedgerLines(context: context, size: size, noteY: verticalOffset, centerX: centerX, staffTop: staffTop, lineSpacing: lineSpacing)
            }

            // Draw notehead
            let noteheadRect = CGRect(x: centerX - 12, y: verticalOffset - 12, width: 24, height: 24)
            context.fill(Circle().path(in: noteheadRect), with: .color(.primary))

            // Draw sharp symbol if needed
            if note.pitch.isSharp {
                let sharpText = Text("♯").font(.system(size: 30, weight: .bold))
                context.draw(sharpText, at: CGPoint(x: centerX - 20, y: verticalOffset))
            }

            // Draw note name if enabled
            if showNoteName {
                let nameText = Text(note.displayName)
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                context.draw(nameText, at: CGPoint(x: centerX, y: verticalOffset))
            }
        }
    }

    private func drawLedgerLines(context: GraphicsContext, size: CGSize, noteY: CGFloat, centerX: CGFloat, staffTop: CGFloat, lineSpacing: CGFloat) {
        let staffHeight = size.height * 0.35
        let bottomStaffLine = staffTop + staffHeight
        let topStaffLine = staffTop

        if noteY > bottomStaffLine + (lineSpacing / 4) {
            // Below staff - draw ALL ledger lines from staff to note
            // Ledger lines are on "line" positions (not spaces)
            // Start at first ledger line position below staff
            var y = bottomStaffLine + lineSpacing / 2

            // Draw ledger lines at every "line" position (lineSpacing intervals)
            // from the staff down to the note
            while y <= noteY + (lineSpacing / 4) {
                // Only draw lines that pass through the note or are between staff and note
                // Ledger lines appear at lineSpacing intervals (full step)
                let stepFromBottom = (y - bottomStaffLine) / (lineSpacing / 2)
                let isOnLine = Int(stepFromBottom.rounded()) % 2 == 0  // Even steps are lines (C4, A3, etc.)

                if isOnLine {
                    var path = Path()
                    path.move(to: CGPoint(x: centerX - 20, y: y))
                    path.addLine(to: CGPoint(x: centerX + 20, y: y))
                    context.stroke(path, with: .color(.primary), lineWidth: 2)
                    print("   Drawing ledger line below at Y=\(y)")
                }
                y += lineSpacing / 2
            }
        } else if noteY < topStaffLine - (lineSpacing / 4) {
            // Above staff - draw ALL ledger lines from staff UP TO (but not necessarily including) note
            var y = topStaffLine - lineSpacing / 2

            // Draw ledger lines at line positions only, up to but not past the note
            while y > noteY - (lineSpacing / 4) {
                let stepFromTop = (topStaffLine - y) / (lineSpacing / 2)
                let isOnLine = Int(stepFromTop.rounded()) % 2 == 0

                if isOnLine {
                    var path = Path()
                    path.move(to: CGPoint(x: centerX - 20, y: y))
                    path.addLine(to: CGPoint(x: centerX + 20, y: y))
                    context.stroke(path, with: .color(.primary), lineWidth: 2)
                    print("   Drawing ledger line above at Y=\(y)")
                }
                y -= lineSpacing / 2
            }
        }
    }

    // Calculate steps on the staff from E4 (bottom line of treble clef)
    // Each step is a line or space (C-D-E-F-G-A-B pattern)
    private func calculateStepsFromE4(note: Note) -> Int {
        let noteOrder = ["C", "D", "E", "F", "G", "A", "B"]
        let pitchName = note.pitch.name.replacingOccurrences(of: "#", with: "")

        guard let noteIndex = noteOrder.firstIndex(of: pitchName) else { return 0 }
        let e4Index = 2  // E is at index 2

        let octaveDiff = note.octave - 4
        let steps = (octaveDiff * 7) + (noteIndex - e4Index)

        return steps
    }

    private func needsLedgerLines(for note: Note) -> Bool {
        // In treble clef:
        // Bottom line: E4 (64)
        // Space below bottom line: D4 (62) - NO ledger line needed
        // First ledger line below: C4 (60) and below
        // Top line: F5 (77)
        // Space above top line: G5 (79), G#5 (80) - NO ledger line needed
        // First ledger line above: A5 (81) and above
        let midi = note.midiNumber
        return midi < 62 || midi > 80
    }
}

#Preview {
    VStack(spacing: 30) {
        StaffView(note: Note(pitch: .E, octave: 4), showNoteName: false)
        StaffView(note: Note(pitch: .A, octave: 3), showNoteName: true)
        StaffView(note: Note(pitch: .G, octave: 4), showNoteName: false)
    }
}
