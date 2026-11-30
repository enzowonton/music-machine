// ─────────────────────────────────────────────
// devin_sketch.pde
// Music Machine, Moon to Moon: Devin, Bass line
//
// This tab is YOURS. The other tabs (look, board, sound) are the same for everyone.
// Needs the Sound library: Sketch > Import Library > Manage Libraries > "Sound"
// Keyboard: number keys = your controls, M = analog/digital, up/down = volume, S = stop
// ─────────────────────────────────────────────

final String PLAYER = "Devin";
final String PART   = "Bass line";

// leave as -1 to find the board by itself, or type the number from the console list
final int PORT_INDEX = -1;

// names your board sends. "" = not used (an unplugged knob sends random numbers)
final String VOLUME_KNOB = "";   // for example "knob1"
final String MODE_KNOB   = "";   // a knob for analog (left) / digital (right)
final String MODE_BUTTON = "";   // a button that flips analog/digital

// control 1 = btn1 or touch1, control 2 = btn2 or touch2, ...
void mySounds() {
  clip("bass", "Bass loop (2 bars)",
    "a#1 c2 c2 c2 a#1 c2 d#2 c2 | f1 g1 g1 g1 f1 g1 a#1 g1", "ubass", "sawbass", HOLD);
  clip("ending", "Ending (4 bars)",
    "f1 g1 g1 g1 f1 g1 b1 g1 | e1 f1 f1 f1 e1 f1 a1 f1 | f1 g1 g1 g1 f1 g1 b1 g1 | f1 g1 g1 g1 f1 g1 b1 g1", "ubass", "sawbass", HOLD);
}
