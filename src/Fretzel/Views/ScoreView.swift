//
//  ScoreView.swift
//  Guitar Fretboard Note Trainer
//

import SwiftUI

struct ScoreView: View {
    let streak: Int
    let onSettingsTap: () -> Void

    var body: some View {
        HStack {
            // Streak display
            HStack(spacing: 8) {
                Image(systemName: "flame.fill")
                    .foregroundColor(streak > 0 ? .orange : .gray)
                    .font(.title3)

                VStack(alignment: .leading, spacing: 0) {
                    Text("Streak")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("\(streak)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                }
            }
            .padding(.horizontal)

            Spacer()

            // Settings button
            Button(action: onSettingsTap) {
                Image(systemName: "gear")
                    .font(.title2)
                    .foregroundColor(.primary)
                    .padding()
            }
        }
        .frame(height: 60)
        .background(Color(uiColor: .systemGray6))
    }
}

#Preview {
    VStack {
        ScoreView(streak: 0, onSettingsTap: {})
        ScoreView(streak: 15, onSettingsTap: {})
    }
}
