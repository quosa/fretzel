//
//  Note.swift
//  Guitar Fretboard Note Trainer
//

import Foundation

/// Represents a musical note with pitch and octave
struct Note: Equatable, Hashable {
    enum Pitch: Int, CaseIterable {
        case C = 0, CSharp, D, DSharp, E, F, FSharp, G, GSharp, A, ASharp, B

        var name: String {
            switch self {
            case .C: return "C"
            case .CSharp: return "C#"
            case .D: return "D"
            case .DSharp: return "D#"
            case .E: return "E"
            case .F: return "F"
            case .FSharp: return "F#"
            case .G: return "G"
            case .GSharp: return "G#"
            case .A: return "A"
            case .ASharp: return "A#"
            case .B: return "B"
            }
        }

        var isSharp: Bool {
            switch self {
            case .CSharp, .DSharp, .FSharp, .GSharp, .ASharp:
                return true
            default:
                return false
            }
        }
    }

    let pitch: Pitch
    let octave: Int

    /// MIDI note number (C4 = 60)
    var midiNumber: Int {
        return (octave + 1) * 12 + pitch.rawValue
    }

    /// Position on treble clef staff (C4 = 0, higher is above)
    var staffPosition: Int {
        let semitonesFromC4 = midiNumber - 60
        return semitonesFromC4
    }

    var displayName: String {
        return "\(pitch.name)\(octave)"
    }

    init(pitch: Pitch, octave: Int) {
        self.pitch = pitch
        self.octave = octave
    }

    init?(midiNumber: Int) {
        guard midiNumber >= 0 && midiNumber <= 127 else { return nil }
        self.octave = (midiNumber / 12) - 1
        guard let pitch = Pitch(rawValue: midiNumber % 12) else { return nil }
        self.pitch = pitch
    }

    /// Creates a note from a string like "E2", "C#4"
    init?(fromString string: String) {
        let trimmed = string.trimmingCharacters(in: .whitespaces)
        guard trimmed.count >= 2 else { return nil }

        let octaveChar = trimmed.last!
        guard let octave = Int(String(octaveChar)) else { return nil }

        let pitchString = String(trimmed.dropLast())
        guard let pitch = Pitch.allCases.first(where: { $0.name == pitchString }) else { return nil }

        self.pitch = pitch
        self.octave = octave
    }
}
