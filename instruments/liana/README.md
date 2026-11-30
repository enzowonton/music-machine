# Liana's instrument

**Part:** Au Claire de la Lune melody that opens the show (bars 1–16) + Chase lead, bars 3–4 (call + second answer)

**Instrument idea:** real guitar, plus her own build (TBD)

**Controls:**

**Sounds:**

## Your part in the song

From `score/claire_into_chase_original_notes.js` (125 bpm).

**1. Opening: Au Claire de la Lune (bars 1–16, about 31 sec).** You open the show alone in the spotlight, on real guitar. Original notes (C major), one note per beat, 4 beats per bar. A dash means hold the note.

- Bars 1–4: C C C D · E – D – · C E D D · C – – –
- Bars 5–8: same as bars 1–4
- Bars 9–12: D D D D · A – A – · D C B A · G – – –
- Bars 13–16: same as bars 1–4 (Devin's bass and Daniel's hats fade in under you here)

```js
// AU CLAIRE DE LA LUNE melody (bars 1-16)
note(`<
  [c4 c4 c4 d4] [e4 d4] [c4 e4 d4 d4] c4
  [c4 c4 c4 d4] [e4 d4] [c4 e4 d4 d4] c4
  [d4 d4 d4 d4] [a3 a3] [d4 c4 b3 a3] g3
  [c4 c4 c4 d4] [e4 d4] [c4 e4 d4 d4] c4
>`).s("gm_acoustic_guitar_nylon")
```

**2. Chase lead, bars 3–4** (Chase starts at song bar 17, C minor; the 8-bar lead loops from there).

Comes right after Sunni. Same call, different answer: Eb C D Bb C D Eb F, then G, Bb, F.

```js
// 5. LEAD CALL + ANSWER (bars 3–4)
note("<[d#5 ~ c5 ~ d5 ~ a#4 c5@3 d5@2 d#5 ~ f5 ~] [g5 ~ a#5@3 ~ f5@7 ~ ~ ~]>").s("sawtooth").lpf(2500).gain(0.6)
```

## Your files

- **liana_board/liana_board.ino** – open in Arduino IDE, upload to your board
- **liana_sketch/liana_sketch.pde** – open in Processing, hit Run
- **liana_sketch/data/** – your sound files go here

These start as copies of the starter code. Change whatever you want, it's yours. Want touch keys or an LED instead? Copy the code from `board/touch_board` or `board/led_starter` into your board file.

See `instruments/enzo` for an example.
