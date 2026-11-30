// ─────────────────────────────────────────────
// bella_sketch.pde
// Music Machine, Moon to Moon: Bella, Kick + snare
//
// This tab is YOURS. The other tabs (look, board, sound) are the same for everyone.
// Needs the Sound library: Sketch > Import Library > Manage Libraries > "Sound"
// Keyboard: number keys = your controls, M = analog/digital, up/down = volume, S = stop
// ─────────────────────────────────────────────

final String PLAYER = "Bella";
final String PART   = "Kick + snare";

// leave as -1 to find the board by itself, or type the number from the console list
final int PORT_INDEX = -1;

// names your board sends. "" = not used (an unplugged knob sends random numbers)
final String VOLUME_KNOB = "";   // for example "knob1"
final String MODE_KNOB   = "";   // a knob for analog (left) / digital (right)
final String MODE_BUTTON = "";   // a button that flips analog/digital

// control 1 = btn1 or touch1, control 2 = btn2 or touch2, ...
void mySounds() {
  clip("kick", "Acoustic kick",
    "bd", "acoustic", "acoustic", HIT);
  clip("snare", "Acoustic snare",
    "sd", "acoustic", "acoustic", HIT);
  clip("kick909", "909 kick",
    "bd", "synth", "synth", HIT);
  clip("snare909", "909 snare",
    "sd", "synth", "synth", HIT);
}
