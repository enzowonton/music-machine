# Rafael: Swells: glass, then AI

From Sandi's cue screen (11/30). Song: Moon to Moon, 125 bpm, 76 bars.

**This code is optional.** Already have code? Totally fine, keep yours. Your bars are below either way.

## When you play

| Bars | Part | Sound | Fade |
|---|---|---|---|
| 13–32 | Glass swell | glass harmonica |  |
| 36–67 | AI swell | filter-sweep synth |  |

## Controls (if you use the prewritten sketch)

- **1** (`btn1` or `touch1`): 4-bar swell, plays once
- **2** (`btn2` or `touch2`): Cut (silence), plays once

Control 1 starts a 4-bar swell. Start one at bars 13, 17, 21, 25, 29, then 36, 40, 44, 48, 52, 56, 60, 64, each a bit louder. The bar 29 swell is cut off by the scratch halfway through bar 32: control 2 cuts it. **Sandi's page gives no pitch for the swells, so C + G is a placeholder.**

## The prewritten files

- **rafael_sketch**: open `rafael_sketch.pde` in Processing, hit Run. Keep all 4 tabs together in the folder.
- **rafael_board**: your Arduino code. Pins and parts weren't changed in this update, except Enzo's. If yours is different, keep yours.

Your sounds are Sandi's recordings (12/2), in your sketch's `data` folder. Delete a .wav to go back to the stand-in.

---

<details><summary>Old README (before 11/30, don't use)</summary>

# Rafael's instrument

**Part:** Chase lead ending, bars 7–8 (+ the quick C D pickup at the end of bar 6)

**Instrument idea:** AI robot that uses AI to make music

**Controls:**

**Sounds:**

## Your part in the song

From `score/claire_into_chase_original_notes.js` (125 bpm). The song opens with 16 bars of Au Claire de la Lune. You come in at **bar 17**, when Chase starts (C minor). Your part loops from there to the end.

You finish each round of the 8-bar lead, after Zitlali's bars 5–6. Start with two quick notes (C D) at the very end of bar 6, then: Eb D C D C Bb · C G F (the F rings out).

```js
// 5. LEAD ENDING (pickup at end of bar 6, then bars 7-8)
note("<[~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ ~ c6 d6] [d#6@5 ~ d6 c6 d6@5 ~ c6 a#5] [c6 ~ g5@2 ~ ~ f5@7 ~ ~ ~]>").s("sawtooth").lpf(2500).gain(0.6)
```

## Your files

- **rafael_board/rafael_board.ino** – open in Arduino IDE, upload to your board
- **rafael_sketch/rafael_sketch.pde** – open in Processing, hit Run
- **rafael_sketch/data/** – your sound files go here

These start as copies of the starter code. Change whatever you want, it's yours. Want touch keys or an LED instead? Copy the code from `board/touch_board` or `board/led_starter` into your board file.

See `instruments/enzo` for an example.

</details>
