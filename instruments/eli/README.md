# Eli: Scratch + Twinkle

From Sandi's cue screen (11/30). Song: Moon to Moon, 125 bpm, 76 bars.

**This code is optional.** Already have code? Totally fine, keep yours. Your bars are below either way.

## When you play

| Bars | Part | Sound | Fade |
|---|---|---|---|
| 32 | RECORD SCRATCH | record scratch |  |
| 34–35 | TWINKLE REMIX | synth pad |  |

## Controls (if you use the prewritten sketch)

- **1** (`btn1` or `touch1`): Record scratch, plays once
- **2** (`btn2` or `touch2`): Twinkle remix (2 bars), plays once

Control 1 on beat 3 of bar 32. Control 2 on beat 1 of bar 34, it plays both bars. The echo on Twinkle is not in the stand-in sound.

## The prewritten files

- **eli_sketch**: open `eli_sketch.pde` in Processing, hit Run. Keep all 4 tabs together in the folder.
- **eli_board**: your Arduino code. Pins and parts weren't changed in this update, except Enzo's. If yours is different, keep yours.

Your sounds are Sandi's recordings (12/2), in your sketch's `data` folder. Delete a .wav to go back to the stand-in.

---

<details><summary>Old README (before 11/30, don't use)</summary>

# Eli's instrument

**Part:** Au Claire de la Lune low notes, under Liana's melody (bars 1–16)

**Instrument idea:** hologram something?

**Controls:**

**Sounds:**

## Your part in the song

From `score/claire_into_chase_original_notes.js` (125 bpm).

Low notes under Liana's guitar while she plays Au Claire de la Lune at the start. One note per bar, held for the whole bar, unless the bar shows two notes (then each one is 2 beats).

- Bars 1–4: C · G · C then G · C
- Bars 5–8: same as bars 1–4
- Bars 9–12: G · F · G · G
- Bars 13–16: same as bars 1–4

When Chase starts at bar 17 you stop (lights / visuals there are still open).

```js
// AU CLAIRE DE LA LUNE low notes (bars 1-16)
note(`<
  c3 g2 [c3 g2] c3
  c3 g2 [c3 g2] c3
  g2 f2 g2 g2
  c3 g2 [c3 g2] c3
>`).s("gm_acoustic_guitar_nylon").gain(0.5)
```

## Your files

- **eli_board/eli_board.ino** – open in Arduino IDE, upload to your board
- **eli_sketch/eli_sketch.pde** – open in Processing, hit Run
- **eli_sketch/data/** – your sound files go here

These start as copies of the starter code. Change whatever you want, it's yours. Want touch keys or an LED instead? Copy the code from `board/touch_board` or `board/led_starter` into your board file.

See `instruments/enzo` for an example.

</details>
