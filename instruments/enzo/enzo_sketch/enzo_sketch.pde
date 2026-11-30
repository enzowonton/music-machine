// ─────────────────────────────────────────────
// enzo_sketch.pde
// Music Machine, Moon to Moon: Enzo, Fast riff
//
// This tab is YOURS. The other tabs (look, board, sound) are the same for everyone.
// Needs the Sound library: Sketch > Import Library > Manage Libraries > "Sound"
// Keyboard: number keys = your controls, M = analog/digital, up/down = volume, S = stop
// ─────────────────────────────────────────────

final String PLAYER = "Enzo";
final String PART   = "Fast riff";

// leave as -1 to find the board by itself, or type the number from the console list
final int PORT_INDEX = -1;

// names your board sends. "" = not used (an unplugged knob sends random numbers)
final String VOLUME_KNOB = "knob1";   // for example "knob1"
final String MODE_KNOB   = "";   // a knob for analog (left) / digital (right)
final String MODE_BUTTON = "btn4";   // a button that flips analog/digital

// control 1 = btn1 or touch1, control 2 = btn2 or touch2, ...
void mySounds() {
  clip("c", "C",
    "c5*16", "harpsi", "pluck", HOLD);
  clip("d", "D",
    "d5*16", "harpsi", "pluck", HOLD);
  clip("eb", "Eb",
    "d#5*16", "harpsi", "pluck", HOLD);
}
