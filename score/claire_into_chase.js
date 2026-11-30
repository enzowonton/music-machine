// "Au Claire de la Lune" into "Chase" (Giorgio Moroder)
// Paste into strudel.cc and press Ctrl+Enter.
//
// Everything runs at Chase's tempo: 125 BPM, C minor (1 cycle = 1 bar).
// Au Claire is played in C minor (E, A, B become Eb, Ab, Bb) so it lands in Chase's key.
//
//   bars 1-12   Au Claire on nylon guitar (~23 sec)
//   bars 13-16  last line of Au Claire + Chase bass pulse fades in, filter opens, hats rise (~8 sec)
//   bars 17-48  Chase, full loop from chase_strudel.js (~61 sec)
//   then it loops back to the start
//
// Au Claire alone (bars 1-16) is about 31 seconds.

setcpm(125 / 4) // 125 BPM, 4 beats per bar

// ---------- AU CLAIRE DE LA LUNE ----------

// melody, one bar per entry (quarter notes; [d#4 d4] = two half notes)
const claireMelody = (bars) => note(bars)
  .s("gm_acoustic_guitar_nylon").gain(0.9).room(0.4)

// low guitar notes under the melody
const claireBass = (bars) => note(bars)
  .s("gm_acoustic_guitar_nylon").gain(0.5).room(0.4)

// ---------- CHASE PARTS (same as chase_strudel.js) ----------

const bassPulse = note("<[a#1 c2 c2 c2 a#1 c2 d#2 c2] [f1 g1 g1 g1 f1 g1 a#1 g1]>")
  .s("sawtooth").decay(0.15).sustain(0.3)

const kickSnare = s("<[bd ~ ~ ~ bd bd ~ ~] [bd ~ ~ ~ bd bd ~ ~]>, ~ ~ sd ~ ~ ~ sd ~")

const hats = s("<[hh*16] [hh*14 oh ~]>")

const pluckArp = note("<[c5*16] [d5*16] [d#5*16] [d5*16]>")
  .s("square").lpf(2000).decay(0.08).sustain(0)

const padChords = note("<[g3,c4] [g3,d4] [g3,c4,d#4] [g3,a#3,d4]>")
  .s("triangle").gain(0.5)

const lead = note(`<
  [d#5 ~ c5 ~ d5 ~ a#4 c5@3 d5@2 d#5 ~ f5 ~] [g5 ~ d6@3 ~ a#5@7 ~ ~ ~]
  [d#5 ~ c5 ~ d5 ~ a#4 c5@3 d5@2 d#5 ~ f5 ~] [g5 ~ a#5@3 ~ f5@7 ~ ~ ~]
  [d#5 ~ c5 ~ d5 ~ a#4 c5@3 d5@2 d#5 ~ f5 ~] [g5 ~ d6@3 ~ a#5@5 ~ ~ c6 d6]
  [d#6@5 ~ d6 c6 d6@5 ~ c6 a#5] [c6 ~ g5@2 ~ ~ f5@7 ~ ~ ~]
>`).s("sawtooth").lpf(2500).gain(0.6)

// ---------- SONG ----------

arrange(
  // bars 1-12: Au Claire, first three lines
  [12, stack(
    claireMelody(`<
      [c4 c4 c4 d4] [d#4 d4] [c4 d#4 d4 d4] c4
      [c4 c4 c4 d4] [d#4 d4] [c4 d#4 d4 d4] c4
      [d4 d4 d4 d4] [g#3 g#3] [d4 c4 a#3 g#3] g3
    >`),
    claireBass(`<
      c3 g2 [c3 g2] c3
      c3 g2 [c3 g2] c3
      g2 g#2 [a#2 g#2] g2
    >`)
  )],

  // bars 13-16: last line of Au Claire while Chase comes in underneath
  [4, stack(
    claireMelody("<[c4 c4 c4 d4] [d#4 d4] [c4 d#4 d4 d4] c4>"),
    claireBass("<c3 g2 [c3 g2] c3>"),
    bassPulse.lpf(saw.range(150, 700).slow(4)).gain(saw.range(0.3, 1).slow(4)),
    hats.gain(saw.range(0, 0.8).slow(4))
  )],

  // bars 17-48: Chase
  [32, stack(
    bassPulse.lpf(700),
    kickSnare,
    hats,
    pluckArp,
    padChords,
    lead
  )]
)
