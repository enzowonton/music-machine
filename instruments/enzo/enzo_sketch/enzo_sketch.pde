// ─────────────────────────────────────────────
// enzo_sketch.pde
// Music Machine, Moon to Moon: Enzo, Fast riff
//
// This tab is YOURS. The other tabs (look, board, sound) are the same for everyone.
// Needs the Sound library: Sketch > Import Library > Manage Libraries > "Sound"
// Keyboard: 1-3 = analog keys, 4-6 = digital keys, up/down = volume, S = stop
// ─────────────────────────────────────────────

final String PLAYER = "Enzo";
final String PART   = "Fast riff";

// leave as -1 to find the board by itself, or type the number from the console list
final int PORT_INDEX = -1;

// names your board sends. "" = not used (an unplugged knob sends random numbers)
final String VOLUME_KNOB = "knob1";   // the slider
final String MODE_KNOB   = "";
final String MODE_BUTTON = "";        // CHANGED: no flip button. Keys 1-3 are analog, 4-6 are digital

// CHANGED (12/1): 6 keys. The first half of the song is analog, the second half digital.
//   1-3 = ANALOG  (piano, bars 17-32)   red LED on the board
//   4-6 = DIGITAL (square pluck, bars 36-67)  blue LED on the board
// Hold 1, 2, 3, 2 for one bar each (analog), then 4, 5, 6, 5 (digital).
// Analog keys play the piano loops in data/ (piano_c_analog.wav ...), made by ../make_piano.py.
// Delete those files and they fall back to the built-in harpsichord.
void mySounds() {
  clip("piano_c",  "C  piano", "c5*16",  "harpsi", "harpsi", HOLD);
  clip("piano_d",  "D  piano", "d5*16",  "harpsi", "harpsi", HOLD);
  clip("piano_eb", "Eb  piano", "d#5*16", "harpsi", "harpsi", HOLD);
  clip("pluck_c",   "C  square pluck", "c5*16",  "pluck", "pluck", HOLD);
  clip("pluck_d",   "D  square pluck", "d5*16",  "pluck", "pluck", HOLD);
  clip("pluck_eb",  "Eb  square pluck", "d#5*16", "pluck", "pluck", HOLD);
  registerMethod("pre", this);   // runs pre() below every frame
}

// CHANGED: the screen turns ANALOG (amber) or DIGITAL (green) by itself,
// based on which side you pressed last
void pre() {
  int last = -1, when = 0;
  for (int i = 0; i < clips.size(); i++) {
    if (clips.get(i).startedAt > when) { when = clips.get(i).startedAt; last = i; }
  }
  if (last >= 0) setDigital(last >= 3);
}
