// Show song: Au Claire de la Lune -> Chase -> record scratch + Turing "In the Mood" solo -> Chase -> back to Au Claire
// Paste into strudel.cc and press Ctrl+Enter.
//
// Everything runs at Chase's tempo: 125 BPM (1 cycle = 1 bar, about 1.9 sec).
// Au Claire keeps its original notes (C major). Chase is in C minor.
//
//   bars  1-12  ANALOG   Au Claire melody alone on guitar (no bass line)
//   bars 13-16  fade     last line of Au Claire, Chase bass + hats creep in
//   bars 17-32  DIGITAL  Chase, everyone in (bar 32 gets cut off halfway by a record scratch)
//   bar  32     scratch  Eli
//   bar  33     pause    everyone stops
//   bars 34-37  solo     "In the Mood" riff, like Alan Turing's 1951 Ferranti Mark 1 recording (one player alone)
//   bars 38-53  DIGITAL  Chase again, everyone back in
//   bars 54-57  fade     Chase fades away (now on major chords) while the guitar comes back with Au Claire's third line
//   bars 58-62  ANALOG   Au Claire's first line, ending on a big C major guitar chord + chime that rings out
//
// About 2 minutes total.

setcpm(125 / 4) // 125 BPM, 4 beats per bar

// ---------- AU CLAIRE DE LA LUNE (original notes) ----------

const guitar = (bars, g = 0.9) => note(bars).s("gm_acoustic_guitar_nylon").gain(g).room(0.4)

const claireLine1 = "[c4 c4 c4 d4] [e4 d4] [c4 e4 d4 d4] c4"
const claireLine3 = "[d4 d4 d4 d4] [a3 a3] [d4 c4 b3 a3] g3"

// ---------- CHASE PARTS ----------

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

const chase = stack(bassPulse.lpf(700), kickSnare, hats, pluckArp, padChords, lead)

// ---------- RECORD SCRATCH (Eli) ----------
// fast zig-zag down-up-down on a buzzy saw + a noise burst (swap in a real scratch sample if someone finds one)
const scratch = stack(
  note("[c6 g5 c5 g4 c4 g3] [g3 c4 g4 c5] [c5 g4 c4 g3 c3 g2]").s("sawtooth").lpf(3000).gain(0.5),
  s("white").lpf(2500).decay(0.12).sustain(0).gain(0.4).fast(3)
)

// ---------- TURING SOLO: "In the Mood" riff ----------
// The Ferranti Mark 1 played music as raw square-wave hoots. This is the riff as a swung 3-note pattern
// that rolls across the bar lines: C chord, C chord, F chord, then lands on C.
const inTheMood = note(`<
  [e4 g4 c5 e4 g4 c5 e4 g4]
  [c5 e4 g4 c5 e4 g4 c5 ~]
  [a4 c5 f5 a4 c5 f5 a4 c5]
  [f5 a4 c5 ~ [e4,g4,c5]@3 ~]
>`).s("square").gain(0.45).swingBy(1/6, 4)

// ---------- SONG ----------

arrange(
  // bars 1-12: ANALOG, Au Claire alone
  [12, stack(
    guitar(`<${claireLine1} ${claireLine1} ${claireLine3}>`)
  )],

  // bars 13-16: Chase creeps in under the last line
  [4, stack(
    guitar(`<${claireLine1}>`),
    bassPulse.lpf(saw.range(150, 700).slow(4)).gain(saw.range(0.3, 1).slow(4)),
    hats.gain(saw.range(0, 0.8).slow(4))
  )],

  // bars 17-31: DIGITAL, Chase
  [15, chase],

  // bar 32: Chase for 2 beats, then the record scratch
  [1, stack(
    chase.early(15).mask("1 0"),
    scratch.mask("0 1")
  )],

  // bar 33: everyone pauses
  [1, silence],

  // bars 34-37: one player alone, Turing's "In the Mood"
  [4, inTheMood],

  // bars 38-53: DIGITAL again, Chase from the top
  [16, chase],

  // bars 54-57: Chase fades out, the guitar comes back.
  // Same Chase sounds and rhythm, but on Au Claire's major chords (G, F, G, G7) so the ending isn't minor.
  [4, stack(
    note("<[f1 g1 g1 g1 f1 g1 b1 g1] [e1 f1 f1 f1 e1 f1 a1 f1] [f1 g1 g1 g1 f1 g1 b1 g1] [f1 g1 g1 g1 f1 g1 b1 g1]>")
      .s("sawtooth").decay(0.15).sustain(0.3)
      .lpf(saw.range(700, 150).slow(4)).gain(saw.range(1, 0.2).slow(4)),
    note("<[g3,b3,d4] [f3,a3,c4] [g3,b3,d4] [g3,b3,d4,f4]>")
      .s("triangle").gain(saw.range(0.5, 0.1).slow(4)),
    hats.gain(saw.range(0.8, 0).slow(4)),
    guitar(`<${claireLine3}>`)
  )],

  // bars 58-60: ANALOG, Au Claire's first line
  [3, guitar("<[c4 c4 c4 d4] [e4 d4] [c4 e4 d4 d4]>")],

  // bars 61-62: the finish, a big C major chord that rings out, with a soft chime on top
  [2, stack(
    note("[c2,g2,c3,e3,g3,c4]").s("gm_acoustic_guitar_nylon").gain(0.9).room(0.8).slow(2),
    // chime: Eli
    note("c6").s("triangle").decay(2.5).sustain(0).gain(0.25).room(0.8).slow(2)
  )]
)
