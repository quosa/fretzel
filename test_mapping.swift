#!/usr/bin/env swift

// Quick validation script for note-to-fretboard mapping
// Run with: swift test_mapping.swift

print("Testing E4 (MIDI 64) positions:")
print("Expected: S1F0, S2F5, S3F9")
print()

// E4 calculations
let e4_midi = 64

// String 1 (high E): Open string E4
let s1_open = 64  // E4
print("String 1, Fret 0: MIDI \(s1_open) -> \(s1_open == e4_midi ? "✅" : "❌")")

// String 2 (B3 = MIDI 59): Fret 5
let s2_fret5 = 59 + 5  // B3 + 5 semitones = E4
print("String 2, Fret 5: MIDI \(s2_fret5) -> \(s2_fret5 == e4_midi ? "✅" : "❌")")

// String 3 (G3 = MIDI 55): Fret 9
let s3_fret9 = 55 + 9  // G3 + 9 semitones = E4
print("String 3, Fret 9: MIDI \(s3_fret9) -> \(s3_fret9 == e4_midi ? "✅" : "❌")")

// String 4 (D3 = MIDI 50): Fret 14 (outside 0-12 range)
let s4_fret14 = 50 + 14  // D3 + 14 semitones = E4
print("String 4, Fret 14: MIDI \(s4_fret14) -> \(s4_fret14 == e4_midi ? "✅ (but outside 0-12 range)" : "❌")")

print()
print("Open Strings:")
print("String 1 (High E): MIDI 64 = E4")
print("String 2 (B):      MIDI 59 = B3")
print("String 3 (G):      MIDI 55 = G3")
print("String 4 (D):      MIDI 50 = D3")
print("String 5 (A):      MIDI 45 = A2")
print("String 6 (Low E):  MIDI 40 = E2")

print()
print("Staff positioning issue:")
print("If high E (MIDI 64 / E4) is displayed between top two lines on staff,")
print("that's correct for treble clef. In treble clef:")
print("  - Bottom line (E4) = MIDI 64")
print("  - Top space (E5) = MIDI 76")
print()
print("So open high E string (E4) should match notes on the BOTTOM line of staff,")
print("NOT between the top two lines!")
