# Bella: Kick + snare

From Sandi's cue screen (11/30). Song: Moon to Moon, 125 bpm, 76 bars.

**This code is optional.** Already have code? Totally fine, keep yours. Your bars are below either way.

## When you play

| Bars | Part | Sound | Fade |
|---|---|---|---|
| 17–32 | Kick + snare | acoustic drums |  |
| 35 | Kick + snare | 909 drum machine | fade in |
| 36–67 | Kick + snare | 909 drum machine |  |

## Controls (if you use the prewritten sketch)

- **1** (`btn1` or `touch1`): Acoustic kick, plays once
- **2** (`btn2` or `touch2`): Acoustic snare, plays once
- **3** (`btn3` or `touch3`): 909 kick, plays once
- **4** (`btn4` or `touch4`): 909 snare, plays once

Your 4 pads: 1-2 for the analog half, 3-4 for the digital half. Kick on 1, 3 and the "&" of 3, snare on 2 and 4. Bar 35: 909 kick on 1, 2, 3, 4, 4&, getting louder. This isn't based on your own code, so keep yours if it works.

## The prewritten files

- **bella_sketch**: open `bella_sketch.pde` in Processing, hit Run. Keep all 4 tabs together in the folder.
- **bella_board**: your Arduino code. Pins and parts weren't changed in this update, except Enzo's. If yours is different, keep yours.

The sounds are stand-ins until we get Sandi's files. How to swap them is at the top of `sound.pde`.

---

<details><summary>Old README (before 11/30, don't use)</summary>

# Bella's instrument

**Part:** Drums: kick + snare

**Instrument idea:** TBD

**Controls:**

**Sounds:**

## Your part in the song

From `score/claire_into_chase_original_notes.js` (125 bpm). The song opens with 16 bars of Au Claire de la Lune. You come in at **bar 17**, when Chase starts (C minor). Your part loops from there to the end.

Kick on 1, 3 and the "and" of 3, snare on 2 and 4. 2 bars, loops.

```js
// 2. DRUMS (kick + snare layers)
s("<[bd ~ ~ ~ bd bd ~ ~] [bd ~ ~ ~ bd bd ~ ~]>, ~ ~ sd ~ ~ ~ sd ~")
```

## Your files

- **bella_board/bella_board.ino** – open in Arduino IDE, upload to your board
- **bella_sketch/bella_sketch.pde** – open in Processing, hit Run
- **bella_sketch/data/** – your sound files go here

These start as copies of the starter code. Change whatever you want, it's yours. Want touch keys or an LED instead? Copy the code from `board/touch_board` or `board/led_starter` into your board file.

See `instruments/enzo` for an example.

</details>
