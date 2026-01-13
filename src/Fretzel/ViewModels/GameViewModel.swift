//
//  GameViewModel.swift
//  Guitar Fretboard Note Trainer
//

import Foundation
import SwiftUI
import Combine

@MainActor
class GameViewModel: ObservableObject {
    @Published var currentNote: Note
    @Published var gameState: GameState = .playing
    @Published var streak: Int = 0
    @Published var tappedPosition: FretPosition?
    @Published var correctPositions: [FretPosition] = []
    @Published var settings = GameSettings()

    init() {
        self.currentNote = FretboardMapper.randomNote()
    }

    func handleTap(at position: FretPosition) {
        guard gameState == .playing else { return }

        tappedPosition = position
        let tappedNote = position.note()
        print("🎸 Tapped: String \(position.string), Fret \(position.fret) -> Note: \(tappedNote?.displayName ?? "nil")")

        let validPositions = FretboardMapper.positions(
            for: currentNote,
            strings: settings.enabledStrings,
            fretRange: settings.fretRange
        )

        print("🎯 Expected: \(currentNote.displayName) (MIDI: \(currentNote.midiNumber))")
        print("   Valid positions: \(validPositions.map { "S\($0.string)F\($0.fret)" }.joined(separator: ", "))")

        if validPositions.contains(position) {
            // Correct answer
            gameState = .correct
            streak += 1
            correctPositions = []

            // Show feedback briefly, then generate new note
            Task {
                try? await Task.sleep(nanoseconds: 700_000_000) // 0.7 seconds
                generateNewNote()
            }
        } else {
            // Incorrect answer
            gameState = .incorrect
            streak = 0
            if settings.showCorrectPositions {
                correctPositions = validPositions
            }

            // Show feedback briefly, then reset to playing state
            Task {
                try? await Task.sleep(nanoseconds: 1_000_000_000) // 1 second
                gameState = .playing
                tappedPosition = nil
                correctPositions = []
            }
        }
    }

    func generateNewNote() {
        currentNote = FretboardMapper.randomNote(
            strings: settings.enabledStrings,
            fretRange: settings.fretRange
        )
        print("🎵 New note (sounding): \(currentNote.displayName) (MIDI: \(currentNote.midiNumber))")
        print("   Written on staff: \(writtenNote(for: currentNote).displayName)")
        gameState = .playing
        tappedPosition = nil
    }

    /// Guitar music is written one octave higher than it sounds
    private func writtenNote(for soundingNote: Note) -> Note {
        return Note(pitch: soundingNote.pitch, octave: soundingNote.octave + 1)
    }

    func resetGame() {
        streak = 0
        gameState = .playing
        tappedPosition = nil
        correctPositions = []
        generateNewNote()
    }
}
