//
//  SettingsView.swift
//  Guitar Fretboard Note Trainer
//

import SwiftUI

struct SettingsView: View {
    @Binding var settings: GameSettings
    let onReset: () -> Void
    @Environment(\.dismiss) private var dismiss

    @State private var minFret: Int
    @State private var maxFret: Int

    init(settings: Binding<GameSettings>, onReset: @escaping () -> Void) {
        self._settings = settings
        self.onReset = onReset
        self._minFret = State(initialValue: settings.wrappedValue.fretRange.lowerBound)
        self._maxFret = State(initialValue: settings.wrappedValue.fretRange.upperBound)
    }

    private let stringNames = [
        (1, "High E (1st)"),
        (2, "B (2nd)"),
        (3, "G (3rd)"),
        (4, "D (4th)"),
        (5, "A (5th)"),
        (6, "Low E (6th)")
    ]

    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Display Options")) {
                    Toggle("Show Note Names", isOn: $settings.showNoteNames)
                    Toggle("Show Correct Positions", isOn: $settings.showCorrectPositions)
                }

                Section(header: Text("Enabled Strings")) {
                    ForEach(stringNames, id: \.0) { stringNum, stringName in
                        Toggle(stringName, isOn: Binding(
                            get: { settings.enabledStrings.contains(stringNum) },
                            set: { isEnabled in
                                if isEnabled {
                                    settings.enabledStrings.insert(stringNum)
                                } else {
                                    settings.enabledStrings.remove(stringNum)
                                }
                            }
                        ))
                    }

                    Button("Enable All Strings") {
                        settings.enabledStrings = Set(1...6)
                    }
                    .disabled(settings.enabledStrings.count == 6)
                }

                Section(header: Text("Fret Range")) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Min Fret:")
                            Spacer()
                            Picker("Min Fret", selection: $minFret) {
                                ForEach(0...12, id: \.self) { fret in
                                    Text("\(fret)").tag(fret)
                                }
                            }
                            .pickerStyle(.menu)
                        }

                        HStack {
                            Text("Max Fret:")
                            Spacer()
                            Picker("Max Fret", selection: $maxFret) {
                                ForEach(0...12, id: \.self) { fret in
                                    Text("\(fret)").tag(fret)
                                }
                            }
                            .pickerStyle(.menu)
                        }

                        Text("Current range: Frets \(minFret) to \(maxFret)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }

                    Button("Reset to Full Range (0-12)") {
                        minFret = 0
                        maxFret = 12
                    }
                    .disabled(minFret == 0 && maxFret == 12)
                }

                Section(header: Text("Practice Presets")) {
                    Button("First Position (Frets 0-5)") {
                        minFret = 0
                        maxFret = 5
                        settings.enabledStrings = Set(1...6)
                    }

                    Button("High Strings Only (E & B)") {
                        settings.enabledStrings = Set([1, 2])
                        minFret = 0
                        maxFret = 12
                    }

                    Button("Low Strings Only (E, A, D)") {
                        settings.enabledStrings = Set([4, 5, 6])
                        minFret = 0
                        maxFret = 12
                    }
                }

                Section {
                    Button("Reset Game", role: .destructive) {
                        onReset()
                        dismiss()
                    }
                }
            }
            .navigationTitle("Settings")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        // Apply fret range changes
                        if minFret <= maxFret {
                            settings.fretRange = minFret...maxFret
                        }
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    SettingsView(settings: .constant(GameSettings()), onReset: {})
}
