//
//  StaffRenderingTests.swift
//  Fretzel Tests
//

import Testing
import Foundation
@testable import Fretzel

@Suite("Staff Rendering Tests")
struct StaffRenderingTests {

    @Test("Notes on staff lines and spaces don't need ledger lines")
    func testNotesOnStaff() {
        // Treble clef staff notes (no ledger lines needed)
        let staffNotes = [
            (note: "E4", midi: 64, needsLedger: false),  // Bottom line
            (note: "F4", midi: 65, needsLedger: false),  // Space
            (note: "G4", midi: 67, needsLedger: false),  // Line
            (note: "A4", midi: 69, needsLedger: false),  // Space
            (note: "B4", midi: 71, needsLedger: false),  // Line
            (note: "C5", midi: 72, needsLedger: false),  // Space
            (note: "D5", midi: 74, needsLedger: false),  // Line
            (note: "E5", midi: 76, needsLedger: false),  // Space
            (note: "F5", midi: 77, needsLedger: false),  // Top line
        ]

        for (noteName, midi, expectedNeedsLedger) in staffNotes {
            let note = Note(midiNumber: midi)!
            let needsLedger = note.midiNumber < 62 || note.midiNumber > 80
            #expect(needsLedger == expectedNeedsLedger,
                   "\(noteName) (MIDI \(midi)) should\(expectedNeedsLedger ? "" : " NOT") need ledger lines")
        }
    }

    @Test("Notes just outside staff don't need ledger lines")
    func testNotesJustOutsideStaff() {
        // D4 - space below staff
        let d4 = Note(pitch: .D, octave: 4)
        #expect(d4.midiNumber == 62)
        #expect(!(d4.midiNumber < 62 || d4.midiNumber > 80), "D4 should NOT need ledger lines")

        // D#4 - space below staff
        let dSharp4 = Note(pitch: .DSharp, octave: 4)
        #expect(dSharp4.midiNumber == 63)
        #expect(!(dSharp4.midiNumber < 62 || dSharp4.midiNumber > 80), "D#4 should NOT need ledger lines")

        // G5 - space above staff
        let g5 = Note(pitch: .G, octave: 5)
        #expect(g5.midiNumber == 79)
        #expect(!(g5.midiNumber < 62 || g5.midiNumber > 80), "G5 should NOT need ledger lines")

        // G#5 - space above staff
        let gSharp5 = Note(pitch: .GSharp, octave: 5)
        #expect(gSharp5.midiNumber == 80)
        #expect(!(gSharp5.midiNumber < 62 || gSharp5.midiNumber > 80), "G#5 should NOT need ledger lines")
    }

    @Test("Notes requiring ledger lines below staff")
    func testLedgerLinesBelowStaff() {
        // E4=0, D4=-1, C4=-2, B3=-3, A3=-4, G3=-5, F3=-6
        let belowStaffNotes = [
            (note: "C4", midi: 60, steps: -2, ledgerLines: 1),   // ON first ledger line
            (note: "B3", midi: 59, steps: -3, ledgerLines: 1),   // Space below first ledger
            (note: "A3", midi: 57, steps: -4, ledgerLines: 2),   // ON second ledger line
            (note: "G3", midi: 55, steps: -5, ledgerLines: 2),   // Space below second ledger
            (note: "F3", midi: 53, steps: -6, ledgerLines: 3),   // ON third ledger line
        ]

        for (noteName, midi, expectedSteps, expectedLedgerCount) in belowStaffNotes {
            let note = Note(midiNumber: midi)!

            // Verify step calculation
            let steps = calculateStepsFromE4(note: note)
            #expect(steps == expectedSteps,
                   "\(noteName) should be \(expectedSteps) steps from E4, got \(steps)")

            // Verify needs ledger lines
            #expect(note.midiNumber < 62, "\(noteName) should need ledger lines")

            // Calculate expected ledger line count
            let calculatedCount = ledgerLinesNeededBelow(steps: steps)
            #expect(calculatedCount == expectedLedgerCount,
                   "\(noteName) needs \(expectedLedgerCount) ledger lines, calculated \(calculatedCount)")
        }
    }

    @Test("Notes requiring ledger lines above staff")
    func testLedgerLinesAboveStaff() {
        // E4=0, F4=1, G4=2, A4=3, B4=4, C5=5, D5=6, E5=7, F5=8, G5=9, A5=10, B5=11, C6=12, D6=13, E6=14
        let aboveStaffNotes = [
            (note: "A5", midi: 81, steps: 10, ledgerLines: 1),   // ON first ledger line
            (note: "B5", midi: 83, steps: 11, ledgerLines: 1),   // Space above first ledger
            (note: "C6", midi: 84, steps: 12, ledgerLines: 2),   // ON second ledger line
            (note: "D6", midi: 86, steps: 13, ledgerLines: 2),   // Space above second ledger
            (note: "E6", midi: 88, steps: 14, ledgerLines: 3),   // ON third ledger line
        ]

        for (noteName, midi, expectedSteps, expectedLedgerCount) in aboveStaffNotes {
            let note = Note(midiNumber: midi)!

            // Verify step calculation
            let steps = calculateStepsFromE4(note: note)
            #expect(steps == expectedSteps,
                   "\(noteName) should be \(expectedSteps) steps from E4, got \(steps)")

            // Verify needs ledger lines
            #expect(note.midiNumber > 80, "\(noteName) should need ledger lines")

            // Calculate expected ledger line count
            let calculatedCount = ledgerLinesNeededAbove(steps: steps)
            #expect(calculatedCount == expectedLedgerCount,
                   "\(noteName) needs \(expectedLedgerCount) ledger lines, calculated \(calculatedCount)")
        }
    }

    // Helper functions
    private func calculateStepsFromE4(note: Note) -> Int {
        let noteOrder = ["C", "D", "E", "F", "G", "A", "B"]
        let pitchName = note.pitch.name.replacingOccurrences(of: "#", with: "")

        guard let noteIndex = noteOrder.firstIndex(of: pitchName) else { return 0 }
        let e4Index = 2

        let octaveDiff = note.octave - 4
        let steps = (octaveDiff * 7) + (noteIndex - e4Index)

        return steps
    }

    private func ledgerLinesNeededBelow(steps: Int) -> Int {
        // Steps from E4 (bottom line = 0):
        // -1: D4 (space below) - 0 ledger lines
        // -2: C4 (first ledger) - 1 ledger line
        // -3: B3 (space) - 1 ledger line
        // -4: A3 (second ledger) - 2 ledger lines
        // -5: G3 (space) - 2 ledger lines
        // -6: F3 (third ledger) - 3 ledger lines
        // Pattern: ledger lines = (abs(steps)) / 2, minimum 0

        if steps >= -1 { return 0 }  // No ledger lines for D4 and above
        return (abs(steps)) / 2
    }

    private func ledgerLinesNeededAbove(steps: Int) -> Int {
        // Steps from E4 (bottom line = 0):
        // F5 (top line) = +8
        // +9: G5 (space above) - 0 ledger lines
        // +10: A5 (first ledger) - 1 ledger line
        // +11: B5 (space) - 1 ledger line
        // +12: C6 (second ledger) - 2 ledger lines
        // +13: D6 (space) - 2 ledger lines
        // +14: E6 (third ledger) - 3 ledger lines
        // Pattern: ledger lines = (steps - 8) / 2, minimum 0

        if steps <= 9 { return 0 }  // No ledger lines for G5 and below
        return (steps - 8) / 2
    }
}
