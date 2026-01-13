//
//  FretPosition.swift
//  Guitar Fretboard Note Trainer
//

import Foundation

/// Represents a position on the guitar fretboard
struct FretPosition: Equatable, Hashable {
    let string: Int  // 1-6, where 1 is high E, 6 is low E
    let fret: Int    // 0-12, where 0 is open string

    init(string: Int, fret: Int) {
        self.string = string
        self.fret = fret
    }

    /// Returns the note at this fret position in standard tuning
    func note() -> Note? {
        // Standard tuning (low to high): E2, A2, D3, G3, B3, E4
        let openStringMIDI: [Int] = [
            64,  // String 1: E4 (high E)
            59,  // String 2: B3
            55,  // String 3: G3
            50,  // String 4: D3
            45,  // String 5: A2
            40   // String 6: E2 (low E)
        ]

        guard string >= 1 && string <= 6 else { return nil }
        guard fret >= 0 && fret <= 12 else { return nil }

        let midiNumber = openStringMIDI[string - 1] + fret
        return Note(midiNumber: midiNumber)
    }
}

/// Maps notes to all possible fretboard positions
struct FretboardMapper {
    /// Returns all valid fret positions for a given note within the specified constraints
    static func positions(for note: Note, strings: Set<Int> = Set(1...6), fretRange: ClosedRange<Int> = 0...12) -> [FretPosition] {
        var positions: [FretPosition] = []

        for string in strings.sorted() {
            for fret in fretRange {
                let position = FretPosition(string: string, fret: fret)
                if let positionNote = position.note(), positionNote == note {
                    positions.append(position)
                }
            }
        }

        return positions
    }

    /// Generates a random note within the guitar range (E2 to E5)
    static func randomNote(strings: Set<Int> = Set(1...6), fretRange: ClosedRange<Int> = 0...12) -> Note {
        // Find all possible notes that can be played on the specified strings and frets
        var possibleNotes = Set<Note>()

        for string in strings {
            for fret in fretRange {
                let position = FretPosition(string: string, fret: fret)
                if let note = position.note() {
                    possibleNotes.insert(note)
                }
            }
        }

        let notesArray = Array(possibleNotes).sorted { $0.midiNumber < $1.midiNumber }
        return notesArray.randomElement() ?? Note(pitch: .E, octave: 4)
    }
}
