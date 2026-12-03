// ─────────────────────────────────────────────
// therese_sketch.pde
// Music Machine, Moon to Moon: Therese, Pad chords
//
// This tab is YOURS. The other tabs (look, board, sound) are the same for everyone.
// Needs the Sound library: Sketch > Import Library > Manage Libraries > "Sound"
// Keyboard: number keys = your controls, M = analog/digital, up/down = volume, S = stop
// ─────────────────────────────────────────────

final String PLAYER = "Therese";
final String PART   = "Pad chords";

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
  clip("ch1", "G C",
    "g3,c4", "strings", "pad", HOLD);
  clip("ch2", "G D",
    "g3,d4", "strings", "pad", HOLD);
  clip("ch3", "G C Eb",
    "g3,c4,d#4", "strings", "pad", HOLD);
  clip("ch4", "G Bb D",
    "g3,a#3,d4", "strings", "pad", HOLD);
  clip("end1", "End: G B D",
    "g3,b3,d4", "strings", "pad", HOLD);
  clip("end2", "End: F A C",
    "f3,a3,c4", "strings", "pad", HOLD);
  clip("end3", "End: G B D F",
    "g3,b3,d4,f4", "strings", "pad", HOLD);
}
