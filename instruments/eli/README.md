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
