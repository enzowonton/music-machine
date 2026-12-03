// ─────────────────────────────────────────────
// z_sketch.pde
// Music Machine, Moon to Moon: Zitlali, Chase riff: the answer
//
// This tab is YOURS. The other tabs (look, board, sound) are the same for everyone.
// Needs the Sound library: Sketch > Import Library > Manage Libraries > "Sound"
// Keyboard: number keys = your controls, M = analog/digital, up/down = volume, S = stop
// ─────────────────────────────────────────────

final String PLAYER = "Zitlali";
final String PART   = "Chase riff: the answer";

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
  clip("loop1", "Loop 1",
    "d#5 ~ c5 ~ d5 ~ a#4 c5@3 d5@2 d#5 ~ f5 ~", "harp", "harp8", HIT);
  clip("loop2", "Loop 2",
    "g5 ~ a#5@7 ~ f5@7 ~ ~ ~", "harp", "harp8", HIT);
  // no recording for these two yet, still the stand-in harp
  clip("pickup", "Pickup C D + ending, bar 1",
    "~@13 c6 d6 | d#6@5 ~ d6 c6 d6@5 ~ c6 a#5", "harp", "harp8", HIT);
  clip("ending", "Ending, bar 2",
    "c6 ~ g5@2 ~ ~ f5@7 ~ ~ ~", "harp", "harp8", HIT);
}
