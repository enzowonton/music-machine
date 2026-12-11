# Therese: Pad chords

From Sandi's cue screen (11/30). Song: Moon to Moon, 125 bpm, 76 bars.

**This code is optional.** Already have code? Totally fine, keep yours. Your bars are below either way.

## When you play

| Bars | Part | Sound | Fade |
|---|---|---|---|
| 17–32 | Pad chords | strings |  |
| 36–71 | Pad chords | synth pad |  |

## Controls (if you use the prewritten sketch)

- **1** (`btn1` or `touch1`): G C, loops while you hold it
- **2** (`btn2` or `touch2`): G D, loops while you hold it
- **3** (`btn3` or `touch3`): G C Eb, loops while you hold it
- **4** (`btn4` or `touch4`): G Bb D, loops while you hold it
- **5** (`btn5` or `touch5`): End: G B D, loops while you hold it
- **6** (`btn6` or `touch6`): End: F A C, loops while you hold it
- **7** (`btn7` or `touch7`): End: G B D F, loops while you hold it

One chord per potato, hold each for one bar: 1 2 3 4, around and around. Ending (bars 68-71): 5 6 5 7, getting quieter.

## The prewritten files

- **therese_sketch**: open `therese_sketch.pde` in Processing, hit Run. Keep all 4 tabs together in the folder.
- **therese_board**: your Arduino code (your 12/8 potato version: 7 potatoes as touch pads on pins 14, 32, 15, 33, 27, 12, 4 (A5). Hands off the potatoes for the first second after it starts).

Your sounds are Sandi's recordings (12/2), in your sketch's `data` folder. Delete a .wav to go back to the stand-in.

---

<details><summary>Old README (before 11/30, don't use)</summary>

# Therese's instrument

**Part:** Pad chords (held)

**Instrument idea:** food instrument, touch bananas or fruit to play notes

**Controls:**

**Sounds:**

## Your part in the song

From `score/claire_into_chase_original_notes.js` (125 bpm). The song opens with 16 bars of Au Claire de la Lune. You come in at **bar 17**, when Chase starts (C minor). Your part loops from there to the end.

4 held chords, one per bar, then it loops: G+C · G+D · G+C+Eb · G+Bb+D. Each chord rings for the whole bar.

```js
// 4. PAD CHORDS
note("<[g3,c4] [g3,d4] [g3,c4,d#4] [g3,a#3,d4]>").s("triangle").gain(0.5)
```

## Your files

- **therese_board/therese_board.ino** – open in Arduino IDE, upload to your board
- **therese_sketch/therese_sketch.pde** – open in Processing, hit Run
- **therese_sketch/data/** – your sound files go here

These start as copies of the starter code. Change whatever you want, it's yours. Want touch keys or an LED instead? Copy the code from `board/touch_board` or `board/led_starter` into your board file.

See `instruments/enzo` for an example.

</details>
