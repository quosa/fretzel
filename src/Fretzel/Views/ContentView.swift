//
//  ContentView.swift
//  Guitar Fretboard Note Trainer
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()
    @State private var showSettings = false

    /// Guitar music is written one octave higher than it sounds
    private var writtenNote: Note {
        Note(pitch: viewModel.currentNote.pitch, octave: viewModel.currentNote.octave + 1)
    }

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 0) {
                // Musical Staff (top 1/3)
                // Display the note one octave higher (guitar transposition)
                StaffView(
                    note: writtenNote,
                    showNoteName: viewModel.settings.showNoteNames
                )
                .frame(height: geometry.size.height * 0.3)
                .background(Color(uiColor: .systemBackground))

                Divider()

                // Fretboard (middle section)
                FretboardView(
                    gameState: viewModel.gameState,
                    tappedPosition: viewModel.tappedPosition,
                    correctPositions: viewModel.correctPositions,
                    enabledStrings: viewModel.settings.enabledStrings,
                    fretRange: viewModel.settings.fretRange,
                    onTap: { position in
                        viewModel.handleTap(at: position)
                    }
                )
                .frame(maxHeight: .infinity)

                Divider()

                // Score and Settings Bar (bottom)
                ScoreView(
                    streak: viewModel.streak,
                    onSettingsTap: {
                        showSettings = true
                    }
                )
            }
        }
        .sheet(isPresented: $showSettings) {
            SettingsView(settings: $viewModel.settings, onReset: {
                viewModel.resetGame()
            })
        }
    }
}

#Preview {
    ContentView()
}
