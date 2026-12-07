# Old Z README (kept for reference, not for Zitlali)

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

## Controls (your 4 buttons)

Each button plays one of your 4 recordings, once per press:

| Button | Sound | Board pin |
|---|---|---|
| 1 (btn1) | Loop 1, analog | GPIO 33 |
| 2 (btn2) | Loop 1, digital | GPIO 15 |
| 3 (btn3) | Loop 2, analog | GPIO 32 |
| 4 (btn4) | Loop 2, digital | GPIO 14 |

Pins come from your breadboard photos (12/6): on the right side of the board, from the bottom, 3rd pin = button 4 (black wire), 4th = button 3 (brown), 5th = button 2 (white), 6th = button 1 (green). Other leg of every button goes to GND. If a button plays the wrong sound, swap the numbers in `BUTTON_PINS` at the top of `z_board.ino`.

## The files

- **z_board**: open `z_board.ino` in Arduino IDE, board = "Adafruit ESP32 Feather", upload.
- **z_sketch**: open `z_sketch.pde` in Processing (needs the Sound library), hit Run. Keep all 4 tabs and the `data` folder together.
- Keyboard test without the board: keys 1-4.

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
