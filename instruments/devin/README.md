# Devin: Bass line

From Sandi's cue screen (11/30). Song: Moon to Moon, 125 bpm, 76 bars.

**This code is optional.** Already have code? Totally fine, keep yours. Your bars are below either way.

## When you play

| Bars | Part | Sound | Fade |
|---|---|---|---|
| 13–16 | Bass line | upright bass | fade in |
| 17–32 | Bass line | upright bass |  |
| 35 | Bass line | saw bass | fade in |
| 36–67 | Bass line | saw bass |  |
| 68–71 | Bass line | saw bass | fade out |

## Controls (if you use the prewritten sketch)

- **1** (`btn1` or `touch1`): Bass C, one bar, plays once
- **2** (`btn2` or `touch2`): Bass G, one bar, plays once
- **3** (`btn3` or `touch3`): Ending, digital bars 68-71, plays once

Sandi changed your sounds on 12/3 from long section loops to one-bar notes. Press 1 and 2 back and forth, one press per bar (C, G, C, G...): analog bars 13-32, digital bars 35-67. Then press 3 at bar 68 for the digital ending. For the fades, put your volume control's name in `VOLUME_KNOB`, or use up/down.

## The prewritten files

- **devin_sketch**: open `devin_sketch.pde` in Processing, hit Run. Keep all 4 tabs together in the folder.
- **devin_board**: your Arduino code (your 12/9 version: buttons 1-4 on pins 27, 33, 32, 14, no knobs). In your sketch, button 4 flips analog/digital (bars 33-34).

Your sounds are Sandi's recordings (updated 12/3), in your sketch's `data` folder. Delete a .wav to go back to the stand-in.

---

<details><summary>Old README (before 11/30, don't use)</summary>

# Devin's instrument

**Part:** Bass pulse (plays the whole song)

**Instrument idea:** TBD

**Controls:**

**Sounds:**

## Your part in the song

From `score/claire_into_chase_original_notes.js` (125 bpm). You come in early: in **bars 13–16** your bass fades in quietly under the last line of Au Claire de la Lune (start soft, get louder and brighter), then plays full from bar 17 to the end.

8th notes, 2 bars, loops. Bar 1: Bb C C C Bb C Eb C · Bar 2: F G G G F G Bb G

```js
// 1. BASS PULSE
note("<[a#1 c2 c2 c2 a#1 c2 d#2 c2] [f1 g1 g1 g1 f1 g1 a#1 g1]>")
  .s("sawtooth").lpf(700).decay(0.15).sustain(0.3)
```

## Your files

- **devin_board/devin_board.ino** – open in Arduino IDE, upload to your board
- **devin_sketch/devin_sketch.pde** – open in Processing, hit Run
- **devin_sketch/data/** – your sound files go here

These start as copies of the starter code. Change whatever you want, it's yours. Want touch keys or an LED instead? Copy the code from `board/touch_board` or `board/led_starter` into your board file.

See `instruments/enzo` for an example.

</details>
