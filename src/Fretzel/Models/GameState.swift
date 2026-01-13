//
//  GameState.swift
//  Guitar Fretboard Note Trainer
//

import Foundation

enum GameState {
    case playing
    case correct
    case incorrect
}

struct GameSettings {
    var showNoteNames: Bool = false
    var enabledStrings: Set<Int> = Set(1...6)
    var fretRange: ClosedRange<Int> = 0...12
    var showCorrectPositions: Bool = true
}
