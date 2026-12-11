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
final String MODE_BUTTON = "btn4";   // button 4 flips analog/digital (press it at bar 33-34, before the saw bass at bar 35)

// control 1 = btn1 or touch1, control 2 = btn2 or touch2, ...
// CHANGED (12/4): Sandi split the bass into one-bar notes (her 12/3 update).
// Press 1 (C bar) and 2 (G bar) back and forth, one press per bar.
// 3 = digital ending, bars 68-71 (there's no analog ending, so analog 3 is only a stand-in).
// The notes and instrument names below are only used if a .wav is missing.
void mySounds() {
  clip("bassC", "Bass C (one bar)", "a#1 c2 c2 c2 a#1 c2 d#2 c2", "ubass", "sawbass", HIT);
  clip("bassG", "Bass G (one bar)", "f1 g1 g1 g1 f1 g1 a#1 g1", "ubass", "sawbass", HIT);
  clip("outro", "Ending (digital bars 68-71)",
    "f1 g1 g1 g1 f1 g1 b1 g1 | e1 f1 f1 f1 e1 f1 a1 f1 | f1 g1 g1 g1 f1 g1 b1 g1 | f1 g1 g1 g1 f1 g1 b1 g1", "ubass", "sawbass", HIT);
}
