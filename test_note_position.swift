// Test E3 positioning on treble clef
// Treble clef: E4 is bottom line
// E3 is one octave below E4 = 7 steps below

let e4_steps = 0  // E4 is at bottom line (reference)
let e3_steps = -7 // E3 is 7 steps below E4 (C-D-E-F-G-A-B = 7 notes)

print("E4 (bottom line): \(e4_steps) steps from E4")
print("E3 (one octave below): \(e3_steps) steps from E4")
print("")
print("E3 should have ledger lines at:")
print("- One ledger line below staff (for D3)")
print("- Two ledger lines below staff (for C3 and B2)")  
print("- Three ledger lines below staff (for A2)")
print("")
print("Actually E3 is between ledger lines 1 and 2 below staff")
