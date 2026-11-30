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
