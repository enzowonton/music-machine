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
// CHANGED (12/6): Zitlali has no mode switch, so each of her 4 buttons plays one of her 4 recordings
// (Sandi's loop1/loop2, analog + digital). Files in data/: z1..z4_analog.wav (the notes are only a fallback).
void mySounds() {
  clip("z1", "Loop 1 (analog)",  "d#5 ~ c5 ~ d5 ~ a#4 c5@3 d5@2 d#5 ~ f5 ~", "harp", "harp", HIT);
  clip("z2", "Loop 1 (digital)", "d#5 ~ c5 ~ d5 ~ a#4 c5@3 d5@2 d#5 ~ f5 ~", "harp8", "harp8", HIT);
  clip("z3", "Loop 2 (analog)",  "g5 ~ a#5@7 ~ f5@7 ~ ~ ~", "harp", "harp", HIT);
  clip("z4", "Loop 2 (digital)", "g5 ~ a#5@7 ~ f5@7 ~ ~ ~", "harp8", "harp8", HIT);
}
