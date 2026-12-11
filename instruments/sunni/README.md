# Sunni: Chase riff: the call

From Sandi's cue screen (11/30). Song: Moon to Moon, 125 bpm, 76 bars.

**This code is optional.** Already have code? Totally fine, keep yours. Your bars are below either way.

## When you play

| Bars | Part | Sound | Fade |
|---|---|---|---|
| 17–18 | Chase riff: call | folk harp |  |
| 21–22 | Chase riff: call | folk harp |  |
| 25–26 | Chase riff: call | folk harp |  |
| 29–30 | Chase riff: call | folk harp |  |
| 36–37 | Chase riff: call | folk harp |  |
| 40–41 | Chase riff: call | folk harp |  |
| 44–45 | Chase riff: call | folk harp |  |
| 48–49 | Chase riff: call | folk harp |  |
| 52–53 | Chase riff: call | folk harp |  |
| 56–57 | Chase riff: call | folk harp |  |
| 60–61 | Chase riff: call | folk harp |  |
| 64–65 | Chase riff: call | folk harp |  |

## Controls (if you use the prewritten sketch)

- **1** (`btn1` or `touch1`): Loop 1, plays once
- **2** (`btn2` or `touch2`): Loop 2, plays once

Two one-bar phrases: control 1 on the first bar, control 2 on the second. You are folk harp in both halves. Your sliders need to send `btn1` / `btn2` when pushed.

## The prewritten files

- **sunni_sketch**: open `sunni_sketch.pde` in Processing, hit Run. Keep all 4 tabs together in the folder.
- **sunni_board**: your Arduino code. Pins and parts weren't changed in this update, except Enzo's. If yours is different, keep yours.

Your sounds are Sandi's recordings (12/2), in your sketch's `data` folder. Delete a .wav to go back to the stand-in.

---

<details><summary>Old README (before 11/30, don't use)</summary>

# Sunni's instrument

**Part:** Lead melody, bars 1–2 (call + first answer)

**Instrument idea:** mini harp, held upright

**Controls:**

**Sounds:**

## Your part in the song

From `score/claire_into_chase_original_notes.js` (125 bpm). The song opens with 16 bars of Au Claire de la Lune. You come in at **bar 17**, when Chase starts (C minor). Your part loops from there to the end.

You open the lead. The call, then the first answer: Eb C D Bb C D Eb F, then G, high D, Bb. Zitlali plays these same notes later (bars 5–6) with a different sound.

```js
// 5. LEAD CALL + ANSWER (bars 1–2)
note("<[d#5 ~ c5 ~ d5 ~ a#4 c5@3 d5@2 d#5 ~ f5 ~] [g5 ~ d6@3 ~ a#5@7 ~ ~ ~]>").s("sawtooth").lpf(2500).gain(0.6)
```

## Your files

- **sunni_board/sunni_board.ino** – open in Arduino IDE, upload to your board
- **sunni_sketch/sunni_sketch.pde** – open in Processing, hit Run
- **sunni_sketch/data/** – your sound files go here

These start as copies of the starter code. Change whatever you want, it's yours. Want touch keys or an LED instead? Copy the code from `board/touch_board` or `board/led_starter` into your board file.

See `instruments/enzo` for an example.

</details>

## Sunni's own code (MiniHarp, sent 12/9)

`MiniHarp/` is the code Sunni sent, running on her Windows laptop:

- **MiniHarp/Arduino/MiniHarp/MiniHarp.ino**: two touch strings, string 1 on A5 (GPIO 4), string 2 on pin 27. Sends `touch1` / `touch2`. Hands off the strings for 2 seconds after it starts.
- **MiniHarp/Processing/MiniHarp/MiniHarp.pde**: plays Loop 1 and Loop 2 (the sounds are in its `data/` folder).
