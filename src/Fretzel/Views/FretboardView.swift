//
//  FretboardView.swift
//  Guitar Fretboard Note Trainer
//

import SwiftUI

struct FretboardView: View {
    let gameState: GameState
    let tappedPosition: FretPosition?
    let correctPositions: [FretPosition]
    let enabledStrings: Set<Int>
    let fretRange: ClosedRange<Int>
    let onTap: (FretPosition) -> Void

    private let stringNames = ["E", "A", "D", "G", "B", "E"]  // Low to high, left to right
    private let markerFrets = [3, 5, 7, 9, 12]

    var body: some View {
        VStack(spacing: 0) {
            // String labels at top
            HStack(spacing: 0) {
                Text("Fret")
                    .font(.caption)
                    .frame(width: 40)

                // Reverse string order: 6 (low E) to 1 (high E), left to right
                ForEach((1...6).reversed(), id: \.self) { string in
                    Text(stringNames[6 - string])  // Map string 6->0, 5->1, etc.
                        .font(.caption)
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .opacity(enabledStrings.contains(string) ? 1.0 : 0.3)
                }
            }
            .padding(.horizontal, 8)
            .padding(.bottom, 4)

            ScrollView {
                VStack(spacing: 0) {
                    ForEach(Array(fretRange), id: \.self) { fret in
                        FretRow(
                            fret: fret,
                            gameState: gameState,
                            tappedPosition: tappedPosition,
                            correctPositions: correctPositions,
                            enabledStrings: enabledStrings,
                            hasMarker: markerFrets.contains(fret),
                            onTap: onTap
                        )
                    }
                }
            }
        }
        .padding()
        .background(Color(uiColor: .systemBackground))
    }
}

struct FretRow: View {
    let fret: Int
    let gameState: GameState
    let tappedPosition: FretPosition?
    let correctPositions: [FretPosition]
    let enabledStrings: Set<Int>
    let hasMarker: Bool
    let onTap: (FretPosition) -> Void

    var body: some View {
        HStack(spacing: 0) {
            // Fret number label
            Text("\(fret)")
                .font(.caption)
                .fontWeight(.semibold)
                .frame(width: 40)
                .foregroundColor(.secondary)

            // String positions - reversed order (low E on left, high E on right)
            ForEach((1...6).reversed(), id: \.self) { string in
                let position = FretPosition(string: string, fret: fret)
                let isTapped = tappedPosition == position
                let isCorrect = correctPositions.contains(position)
                let isEnabled = enabledStrings.contains(string)

                Button(action: {
                    if isEnabled {
                        onTap(position)
                    }
                }) {
                    ZStack {
                        // Background
                        Rectangle()
                            .fill(backgroundColor(for: position, isTapped: isTapped, isCorrect: isCorrect))
                            .overlay(
                                Rectangle()
                                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                            )

                        // Fret marker dots (on D and G strings: strings 4 and 3)
                        if hasMarker && (string == 3 || string == 4) {
                            Circle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(width: 8, height: 8)
                        }

                        // Feedback indicators
                        if isTapped || isCorrect {
                            Circle()
                                .fill(feedbackColor(isTapped: isTapped, isCorrect: isCorrect))
                                .frame(width: 20, height: 20)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .frame(height: 50)
                }
                .buttonStyle(PlainButtonStyle())
                .disabled(!isEnabled)
                .opacity(isEnabled ? 1.0 : 0.3)
            }
        }
        .frame(height: 50)
    }

    private func backgroundColor(for position: FretPosition, isTapped: Bool, isCorrect: Bool) -> Color {
        if isTapped && gameState == .correct {
            return Color.green.opacity(0.3)
        } else if isTapped && gameState == .incorrect {
            return Color.red.opacity(0.3)
        } else if isCorrect && gameState == .incorrect {
            return Color.green.opacity(0.2)
        }
        return Color(uiColor: .systemGray6)
    }

    private func feedbackColor(isTapped: Bool, isCorrect: Bool) -> Color {
        if isTapped && gameState == .correct {
            return Color.green
        } else if isTapped && gameState == .incorrect {
            return Color.red
        } else if isCorrect {
            return Color.green.opacity(0.7)
        }
        return Color.clear
    }
}

#Preview {
    FretboardView(
        gameState: .playing,
        tappedPosition: nil,
        correctPositions: [],
        enabledStrings: Set(1...6),
        fretRange: 0...12,
        onTap: { _ in }
    )
}
