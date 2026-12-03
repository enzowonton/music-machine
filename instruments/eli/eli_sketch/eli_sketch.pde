// ─────────────────────────────────────────────
// eli_sketch.pde
// Music Machine, Moon to Moon: Eli, Scratch + Twinkle
//
// This tab is YOURS. The other tabs (look, board, sound) are the same for everyone.
// Needs the Sound library: Sketch > Import Library > Manage Libraries > "Sound"
// Keyboard: number keys = your controls, M = analog/digital, up/down = volume, S = stop
// ─────────────────────────────────────────────

final String PLAYER = "Eli";
final String PART   = "Scratch + Twinkle";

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
  clip("scratch", "Record scratch",
    "scratch ~", "fx", "fx", HIT);
  clip("twinkle", "Twinkle remix (bars 34-35)",
    "c5 c5 g5 g5 g#5 g#5 g5@2 | g#5 g#5 g5@2 g5*4 g5*2 c5 c4", "pad", "pad", HIT);
}
