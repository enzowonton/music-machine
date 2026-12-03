# Daniel: Hi-hats + crashes

From Sandi's cue screen (11/30). Song: Moon to Moon, 125 bpm, 76 bars.

**This code is optional.** Already have code? Totally fine, keep yours. Your bars are below either way.

## When you play

| Bars | Part | Sound | Fade |
|---|---|---|---|
| 13–16 | Hi-hats | acoustic drums | fade in |
| 17–32 | Hi-hats | acoustic drums |  |
| 33 | GLASS SHATTER | glass shatter recording |  |
| 35 | GLASS SHATTER | glass shatter recording |  |
| 36–52 | Hi-hats | 909 drum machine |  |
| 53 | METAL CRASH + Hi-hats | metal crash recording + 909 drum machine |  |
| 54 | Hi-hats | 909 drum machine |  |
| 55 | METAL CRASH + Hi-hats | metal crash recording + 909 drum machine |  |
| 56 | Hi-hats | 909 drum machine |  |
| 57 | METAL CRASH + Hi-hats | metal crash recording + 909 drum machine |  |
| 58 | Hi-hats | 909 drum machine |  |
| 59 | METAL CRASH + Hi-hats | metal crash recording + 909 drum machine |  |
| 60 | Hi-hats | 909 drum machine |  |
| 61 | METAL CRASH + Hi-hats | metal crash recording + 909 drum machine |  |
| 62 | Hi-hats | 909 drum machine |  |
| 63 | METAL CRASH + Hi-hats | metal crash recording + 909 drum machine |  |
| 64 | Hi-hats | 909 drum machine |  |
| 65 | METAL CRASH + Hi-hats | metal crash recording + 909 drum machine |  |
| 66 | Hi-hats | 909 drum machine |  |
| 67 | METAL CRASH + Hi-hats | metal crash recording + 909 drum machine |  |
| 68–71 | Hi-hats | 909 drum machine | fade out |

## Controls (if you use the prewritten sketch)

- **1** (`btn1` or `touch1`): Cymbals, plays once: the analog take covers bars 13-32, the digital take bars 36-71
- **2** (`btn2` or `touch2`): Glass 1, plays once
- **3** (`btn3` or `touch3`): Glass 2, plays once
- **4** (`btn4` or `touch4`): Metal crashes, plays once (bars 53-67)

Press control 1 once at bar 13 (analog), and again at bar 36 after switching to digital. Each recording runs its whole section, so there's nothing to hold. Glass on beat 1 of bars 33 and 35 (1 then 2). Control 4 at bar 53 plays all the metal crashes through bar 67. Fade with your volume control (name it in `VOLUME_KNOB`) or up/down.

## The prewritten files

- **daniel_sketch**: open `daniel_sketch.pde` in Processing, hit Run. Keep all 4 tabs together in the folder.
- **daniel_board**: your Arduino code. Pins and parts weren't changed in this update, except Enzo's. If yours is different, keep yours.

Your sounds are Sandi's recordings (12/2), in your sketch's `data` folder. Delete a .wav to go back to the stand-in.

---

<details><summary>Old README (before 11/30, don't use)</summary>

# Daniel's instrument

**Part:** Drums: hi-hats

**Instrument idea:** beat machine on a table, pads or buttons trigger beats

**Controls:**

**Sounds:**

## Your part in the song

From `score/claire_into_chase_original_notes.js` (125 bpm). You come in early: in **bars 13–16** your hats start silent and get louder under the last line of Au Claire de la Lune, then play full from bar 17 to the end.

Fast 16th-note closed hats, with an open hat at the end of bar 2. 2 bars, loops.

```js
// 2. DRUMS (hi-hat layer)
s("<[hh*16] [hh*14 oh ~]>")
```

## Your files

- **daniel_board/daniel_board.ino** – open in Arduino IDE, upload to your board
- **daniel_sketch/daniel_sketch.pde** – open in Processing, hit Run
- **daniel_sketch/data/** – your sound files go here

These start as copies of the starter code. Change whatever you want, it's yours. Want touch keys or an LED instead? Copy the code from `board/touch_board` or `board/led_starter` into your board file.

See `instruments/enzo` for an example.

</details>
