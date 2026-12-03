# Zitlali: Chase riff: the answer

From Sandi's cue screen (11/30). Song: Moon to Moon, 125 bpm, 76 bars.

**This code is optional.** Already have code? Totally fine, keep yours. Your bars are below either way.

## When you play

| Bars | Part | Sound | Fade |
|---|---|---|---|
| 19–20 | Chase riff: answer | concert harp |  |
| 22 | Pickup into the answer | concert harp |  |
| 23–24 | Chase riff: answer | concert harp |  |
| 27–28 | Chase riff: answer | concert harp |  |
| 30 | Pickup into the answer | concert harp |  |
| 31–32 | Chase riff: answer | concert harp |  |
| 38–39 | Chase riff: answer | 8-bit harp |  |
| 41 | Pickup into the answer | 8-bit harp |  |
| 42–43 | Chase riff: answer | 8-bit harp |  |
| 46–47 | Chase riff: answer | 8-bit harp |  |
| 49 | Pickup into the answer | 8-bit harp |  |
| 50–51 | Chase riff: answer | 8-bit harp |  |
| 54–55 | Chase riff: answer | 8-bit harp |  |
| 57 | Pickup into the answer | 8-bit harp |  |
| 58–59 | Chase riff: answer | 8-bit harp |  |
| 62–63 | Chase riff: answer | 8-bit harp |  |
| 65 | Pickup into the answer | 8-bit harp |  |
| 66–67 | Chase riff: answer | 8-bit harp |  |

## Controls (if you use the prewritten sketch)

- **1** (`btn1` or `touch1`): Loop 1, plays once (analog or digital take)
- **2** (`btn2` or `touch2`): Loop 2, plays once (analog or digital take)
- **3** (`btn3` or `touch3`): Pickup C D + ending, bar 1, plays once (still a stand-in)
- **4** (`btn4` or `touch4`): Ending, bar 2, plays once (still a stand-in)

Four phrases, plus a switch that sends `switch` for analog/digital. Control 3 starts on the "&" of beat 4, right BEFORE bars 23, 31, 42, 50, 58 and 66 (that is the C D pickup).

## The prewritten files

- **z_sketch**: open `z_sketch.pde` in Processing, hit Run. Keep all 4 tabs together in the folder.
- **z_board**: your Arduino code. Pins and parts weren't changed in this update, except Enzo's. If yours is different, keep yours.

Your sounds are Sandi's recordings (12/2), in your sketch's `data` folder. Delete a .wav to go back to the stand-in.

---

<details><summary>Old README (before 11/30, don't use)</summary>

# Z's instrument

**Part:** Lead melody, bars 5–6 (call + third answer)

**Instrument idea:** TBD

**Controls:**

**Sounds:**

## Your part in the song

From `score/claire_into_chase_original_notes.js` (125 bpm). The song opens with 16 bars of Au Claire de la Lune. You come in at **bar 17**, when Chase starts (C minor). Your part loops from there to the end.

Same notes as Sunni's bars 1–2, played with a different sound: Eb C D Bb C D Eb F, then G, high D, Bb. Your last Bb is cut a little short because the ending (bars 7–8) starts with two quick notes (C D) at the very end of bar 6.

```js
// 5. LEAD CALL + ANSWER (same notes as Sunni, played in bars 5–6)
note("<[d#5 ~ c5 ~ d5 ~ a#4 c5@3 d5@2 d#5 ~ f5 ~] [g5 ~ d6@3 ~ a#5@7 ~ ~ ~]>").s("sawtooth").lpf(2500).gain(0.6)
```

## Your files

- **z_board/z_board.ino** – open in Arduino IDE, upload to your board
- **z_sketch/z_sketch.pde** – open in Processing, hit Run
- **z_sketch/data/** – your sound files go here

These start as copies of the starter code. Change whatever you want, it's yours. Want touch keys or an LED instead? Copy the code from `board/touch_board` or `board/led_starter` into your board file.

See `instruments/enzo` for an example.

</details>
