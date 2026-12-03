// ─────────────────────────────────────────────
// liana_sketch.pde
// Music Machine, Moon to Moon: Liana, Guitar-plant: strum loop with Therese
//
// This tab is YOURS. The other tabs (look, board, sound) are the same for everyone.
// Needs the Sound library: Sketch > Import Library > Manage Libraries > "Sound"
// Keyboard: number keys = your controls, M = analog/digital, up/down = volume, S = stop
// ─────────────────────────────────────────────

final String PLAYER = "Liana";
final String PART   = "Guitar-plant: strum loop with Therese";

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
  clip("loop", "Plant loop",
    "g3,c4@3 g3,c4 | g3,d4@3 g3,d4 | g3,c4,d#4@3 g3,c4,d#4 | g3,a#3,d4@3 g3,a#3,d4", "nylon", "nylon", TOGGLE);
}
