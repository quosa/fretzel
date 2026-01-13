//
//  FretboardMapperTests.swift
//  Guitar Fretboard Note Trainer Tests
//

import Testing
import Foundation
@testable import Fretzel

@Suite("Fretboard Mapper Tests")
struct FretboardMapperTests {

    @Test("E4 positions are correct")
    func testE4Positions() {
        // E4 (MIDI 64) should be at:
        // - String 1 (high E), Fret 0 (open)
        // - String 2 (B), Fret 5
        // - String 3 (G), Fret 9
        // - String 4 (D), Fret 14 (but we only go to fret 12)

        let e4 = Note(pitch: .E, octave: 4)
        #expect(e4.midiNumber == 64, "E4 should be MIDI note 64")

        let positions = FretboardMapper.positions(for: e4, strings: Set(1...6), fretRange: 0...12)

        // Expected positions within 0-12 fret range
        let expectedPositions = [
            FretPosition(string: 1, fret: 0),
            FretPosition(string: 2, fret: 5),
            FretPosition(string: 3, fret: 9)
        ]

        #expect(positions.count == 3, "E4 should have 3 positions on frets 0-12")

        for expected in expectedPositions {
            #expect(positions.contains(expected),
                   "E4 should be playable at String \(expected.string), Fret \(expected.fret)")

            // Verify the note at that position is actually E4
            let note = expected.note()
            #expect(note != nil, "Position should produce a valid note")
            #expect(note?.midiNumber == 64, "Note at S\(expected.string)F\(expected.fret) should be E4 (MIDI 64)")
        }
    }

    @Test("Open strings produce correct notes")
    func testOpenStrings() {
        // Test all open string positions
        let openStrings = [
            (string: 1, note: "E4", midi: 64),  // High E
            (string: 2, note: "B3", midi: 59),  // B
            (string: 3, note: "G3", midi: 55),  // G
            (string: 4, note: "D3", midi: 50),  // D
            (string: 5, note: "A2", midi: 45),  // A
            (string: 6, note: "E2", midi: 40)   // Low E
        ]

        for (string, expectedName, expectedMidi) in openStrings {
            let position = FretPosition(string: string, fret: 0)
            let note = position.note()

            #expect(note != nil, "Open string \(string) should produce a note")
            #expect(note?.midiNumber == expectedMidi,
                   "Open string \(string) should be \(expectedName) (MIDI \(expectedMidi))")
            #expect(note?.displayName == expectedName,
                   "Open string \(string) should display as \(expectedName)")
        }
    }

    @Test("A3 positions are correct")
    func testA3Positions() {
        // A3 (MIDI 57) should be at:
        // - String 3 (G3 = 55), Fret 2 -> 55 + 2 = 57 ✓
        // - String 4 (D3 = 50), Fret 7 -> 50 + 7 = 57 ✓
        // - String 5 (A2 = 45), Fret 12 -> 45 + 12 = 57 ✓
        // String 6 (E2 = 40), Fret 17 is outside 0-12 range

        let a3 = Note(pitch: .A, octave: 3)
        #expect(a3.midiNumber == 57, "A3 should be MIDI note 57")

        let positions = FretboardMapper.positions(for: a3, strings: Set(1...6), fretRange: 0...12)

        let expectedPositions = [
            FretPosition(string: 3, fret: 2),
            FretPosition(string: 4, fret: 7),
            FretPosition(string: 5, fret: 12)
        ]

        #expect(positions.count == 3, "A3 should have 3 positions on frets 0-12")

        for expected in expectedPositions {
            #expect(positions.contains(expected),
                   "A3 should be playable at String \(expected.string), Fret \(expected.fret)")

            let note = expected.note()
            #expect(note?.midiNumber == 57, "Note at S\(expected.string)F\(expected.fret) should be A3")
        }
    }

    @Test("High E string 12th fret is E5")
    func testHighEString12thFret() {
        // String 1 (high E), Fret 12 should be E5 (MIDI 76)
        let position = FretPosition(string: 1, fret: 12)
        let note = position.note()

        #expect(note != nil, "High E string 12th fret should produce a note")
        #expect(note?.displayName == "E5", "High E string 12th fret should be E5")
        #expect(note?.midiNumber == 76, "High E string 12th fret should be MIDI 76")
    }

    @Test("Low E string 12th fret is E3")
    func testLowEString12thFret() {
        // String 6 (low E), Fret 12 should be E3 (MIDI 52)
        let position = FretPosition(string: 6, fret: 12)
        let note = position.note()

        #expect(note != nil, "Low E string 12th fret should produce a note")
        #expect(note?.displayName == "E3", "Low E string 12th fret should be E3")
        #expect(note?.midiNumber == 52, "Low E string 12th fret should be MIDI 52")
    }
}
