// ─────────────────────────────────────────────
// daniel_sketch.pde
// Music Machine, Moon to Moon: Daniel, Hi-hats + crashes
//
// This tab is YOURS. The other tabs (look, board, sound) are the same for everyone.
// Needs the Sound library: Sketch > Import Library > Manage Libraries > "Sound"
// Keyboard: number keys = your controls, M = analog/digital, up/down = volume, S = stop
// ─────────────────────────────────────────────

final String PLAYER = "Daniel";
final String PART   = "Hi-hats + crashes";

// leave as -1 to find the board by itself, or type the number from the console list
final int PORT_INDEX = -1;

// names your board sends. "" = not used (an unplugged knob sends random numbers)
final String VOLUME_KNOB = "";   // for example "knob1"
final String MODE_KNOB   = "";   // a knob for analog (left) / digital (right)
final String MODE_BUTTON = "";   // a button that flips analog/digital

// control 1 = btn1 or touch1, control 2 = btn2 or touch2, ...
// CHANGED (12/3): Sandi's recorded sounds are in data/ (from her Drive folder, 12/2).
// The notes and instrument names below are only used if a .wav is missing.
void mySounds() {
  clip("cymbals", "Cymbals (analog bars 13-32, digital bars 36-71)",
    "hh*16 | hh*14 oh ~", "acoustic", "synth", HIT);
  clip("glass1", "Glass 1",
    "glass", "fx", "fx", HIT);
  clip("glass2", "Glass 2",
    "glass", "fx", "fx", HIT);
  clip("metal", "Metal crashes (bars 53-67)",
    "metal", "fx", "fx", HIT);
}
