# Enzo: Fast riff

From Sandi's cue screen (11/30). Song: Moon to Moon, 125 bpm, 76 bars.

**This code is optional.** Already have code? Totally fine, keep yours. Your bars are below either way.

## When you play

| Bars | Part | Sound | Fade |
|---|---|---|---|
| 17–32 | Fast riff | harpsichord |  |
| 36–67 | Fast riff | square pluck |  |

## Controls (if you use the prewritten sketch)

- **1** (`btn1` or `touch1`): C, loops while you hold it
- **2** (`btn2` or `touch2`): D, loops while you hold it
- **3** (`btn3` or `touch3`): Eb, loops while you hold it

Hold key 1, 2, 3, 2 for one bar each. Key 4 flips analog/digital. Slider = volume. The older sketch with the piano drawing is still in `synth_piano`.

## The prewritten files

- **enzo_sketch**: open `enzo_sketch.pde` in Processing, hit Run. Keep all 4 tabs together in the folder.
- **enzo_board**: your Arduino code. Pins and parts weren't changed in this update, except Enzo's. If yours is different, keep yours.

The sounds are stand-ins until we get Sandi's files. How to swap them is at the top of `sound.pde`.

---

<details><summary>Old README (before 11/30, don't use)</summary>

# Enzo's instrument

**Part:** Pluck arp

**Instrument idea:** little synth piano: 4 button keys play the bass, a slider sets volume, an LED lights while a key is held

**Controls:** 4 buttons (pins 14, 32, 15, 33) play the bass notes for our chords, 1 slide pot on A2 = volume, LED on pin 21 (220 ohm). Keyboard to test: 1 2 3 4 for bass, a–l for higher notes

**Sounds:** held bass notes on A, F, C, G (our chords are Am F C G)

## My part in the song

From `score/claire_into_chase_original_notes.js` (125 bpm). The song opens with 16 bars of Au Claire de la Lune. You come in at **bar 17**, when Chase starts (C minor). Your part loops from there to the end.

One note per bar repeated in 16ths: C, D, Eb, D. 4 bars, loops. Played on `synth_piano`: hold key 1, 2, 3, 2 for one bar each.

```js
// 3. PLUCK ARP
note("<[c5*16] [d5*16] [d#5*16] [d5*16]>").s("square").lpf(2000).decay(0.08).sustain(0)
```

## What I changed from the starter

This is the example, so here's what making it yours looks like. Search the sketch for `CHANGED`.

- **Buttons play bass instead of drums:** button 1 = A, 2 = F, 3 = C, 4 = G. The note holds as long as you hold the button, so you can play one per bar along with the chords.
- **The chord name shows big on screen** while you hold it
- **NOTE_OCTAVE** from 0 to -1, so the a–l notes are an octave lower
- **One slider instead of two knobs**, and an **LED on pin 21** that lights while you hold a key and blinks on "flash"
- **Note length:** longer, fuller notes so they ring out instead of plinking

Small changes are fine. Change a setting, hit Run, listen.

## Your files

- **enzo_board/enzo_board.ino** – open in Arduino IDE, upload to your board
- **enzo_sketch/enzo_sketch.pde** – open in Processing, hit Run
- **enzo_sketch/data/** – sound files go here

</details>
