// ─────────────────────────────────────────────
// sound.pde   SHARED TAB, same in everyone's sketch. Please don't edit it here.
// Makes the stand-in sounds and plays them.
//
// Want a real recording instead? Put it in your data folder, named after the
// clip id + the sound, like  riff_analog.wav  or  riff_digital.wav
// Loops need to be exactly the right length (1 bar = 1.92 seconds at 125 bpm).
// ─────────────────────────────────────────────
import processing.sound.*;
import java.util.ArrayList;

final int   BPM  = 125;
final int   RATE = 44100;
final float BAR_SEC = 60.0 / BPM * 4;

final int HIT = 0;      // press = plays once
final int HOLD = 1;     // loops while you hold it
final int TOGGLE = 2;   // press = start looping, press again = stop

ArrayList<Clip> clips = new ArrayList<Clip>();   // clip 1 = btn1 or touch1, and so on
boolean digital = false;                         // false = analog half, true = digital half
float volume = 0.8;
Sound master;

// id, name on screen, notes (bars split by |), analog sound, digital sound, HIT / HOLD / TOGGLE
void clip(String id, String label, String notes, String analog, String digi, int mode) {
  Clip c = new Clip(id, label, mode);
  c.a = loadSound(id + "_analog.wav", notes, analog, mode);
  // same sound in both halves? share it unless there's a separate digital file
  if (analog.equals(digi) && dataFile(id + "_digital.wav").exists() == false) c.d = c.a;
  else c.d = loadSound(id + "_digital.wav", notes, digi, mode);
  clips.add(c);
}

AudioSample loadSound(String file, String notes, String inst, int mode) {
  if (dataFile(file).exists()) return new SoundFile(this, file);
  return new AudioSample(this, render(notes, inst, mode != HIT), RATE);
}

void setVolume(float v) {
  volume = constrain(v, 0, 1);
  master.volume(volume);
}

void setDigital(boolean d) { digital = d; }   // the next sound you start uses the new one

void stopAll() {
  for (Clip c : clips) c.stop();
}

class Clip {
  String id, label;
  int mode;
  AudioSample a, d, now;
  boolean looping = false;
  int startedAt = -100000;
  float glow = 0;

  Clip(String id, String label, int mode) { this.id = id; this.label = label; this.mode = mode; }

  void press() {
    if (mode == TOGGLE && looping) { stop(); return; }
    if (id.equals("stop")) stopAll();   // a control named stop cuts everything
    if (now != null) now.stop();
    now = digital ? d : a;
    if (mode == HIT) now.play();
    else { now.loop(); looping = true; }
    startedAt = millis();
    glow = 1;
    hitVisual(clips.indexOf(this));
    sendToBoard("flash");
  }

  void release() { if (mode == HOLD) stop(); }

  void stop() {
    if (now != null) now.stop();
    looping = false;
  }
}

// ── MAKING THE SOUNDS ────────────────────────
// reads the same note shorthand as Strudel: ~ rest, @3 longer, *16 repeat, a,b chord, ^4 hold for 4 bars

float[] render(String notes, String inst, boolean isLoop) {
  String[] bars = split(notes, '|');
  int barLen = round(BAR_SEC * RATE);
  int len = barLen * bars.length;
  float[] buf = new float[len + (isLoop ? 0 : RATE * 2)];   // hits get room to ring out
  for (int b = 0; b < bars.length; b++) {
    // "drums" layers are split with &
    for (String layer : split(bars[b], '&')) {
      String[] toks = splitTokens(layer);
      float total = 0, acc = 0;
      for (String t : toks) total += weight(t);
      for (String t : toks) {
        float w = weight(t);
        String n = t.indexOf('@') >= 0 ? t.substring(0, t.indexOf('@')) : t;
        int reps = 1;
        if (n.indexOf('*') >= 0) { reps = int(n.substring(n.indexOf('*') + 1)); n = n.substring(0, n.indexOf('*')); }
        for (int r = 0; r < reps; r++) {
          float s = (acc + w * r / reps) / total, l = w / reps / total;
          if (!n.equals("~")) {
            // ^4 on the end = hold it for 4 bars
            float hold = n.indexOf('^') >= 0 ? float(split(n, '^')[1]) : 1;
            for (String one : split(split(n, '^')[0], ',')) addNote(buf, b * barLen + int(s * barLen), l * BAR_SEC * hold, one, inst, isLoop);
          }
        }
        acc += w;
      }
    }
  }
  float peak = 0;
  for (float v : buf) peak = max(peak, abs(v));
  if (peak > 0) for (int i = 0; i < buf.length; i++) buf[i] *= 0.6 / peak;
  return isLoop ? buf : trimStart(buf);
}

// cuts silence off the front, so a pickup plays the moment you press
float[] trimStart(float[] buf) {
  int i = 0;
  while (i < buf.length && buf[i] == 0) i++;
  return i >= buf.length ? buf : subset(buf, max(0, i - 1));
}

float weight(String t) { return t.indexOf('@') >= 0 ? float(split(t, '@')[1]) : 1; }

float noteFreq(String n) {
  int pc = "c d ef g a b".indexOf(n.charAt(0));   // position = semitones from C
  boolean sharp = n.indexOf('#') >= 0;
  int oct = int(n.substring(sharp ? 2 : 1));
  int midi = (oct + 1) * 12 + pc + (sharp ? 1 : 0);
  return 440 * pow(2, (midi - 69) / 12.0);
}

void addNote(float[] buf, int start, float dur, String n, String inst, boolean wrap) {
  // a note cut to its own length (pads, basses) or left to ring (plucked things, drums)
  boolean drum = n.equals("bd") || n.equals("sd") || n.equals("hh") || n.equals("oh")
    || n.equals("scratch") || n.equals("glass") || n.equals("metal");
  boolean rings = drum || inst.equals("nylon") || inst.equals("folkharp") || inst.equals("harp") || inst.equals("harpsi") || inst.equals("ubass");
  float length = rings ? max(dur, drum ? 1.6 : 1.2) : dur;
  if (n.equals("scratch")) length = dur;
  int count = int(length * RATE);
  float f = drum ? 0 : noteFreq(n);
  float ph = 0;
  for (int i = 0; i < count; i++) {
    int at = start + i;
    if (at >= buf.length) { if (!wrap) break; at %= buf.length; }   // loops wrap their tails around
    float t = i / (float) RATE;
    float v = drum ? drumVoice(n, inst, t, length) : noteVoice(inst, f, t, dur);
    float edge = min(1, t / 0.003) * min(1, (length - t) / 0.02);  // no clicks at the ends
    buf[at] += v * edge;
  }
}

float harm(float f, float t, int count, float rolloff, boolean oddOnly) {
  float v = 0;
  for (int k = 1; k <= count; k += oddOnly ? 2 : 1) {
    if (f * k > 12000) break;
    v += sin(TWO_PI * ((f * k * t) % 1)) / pow(k, rolloff);
  }
  return v;
}

float noteVoice(String inst, float f, float t, float dur) {
  if (inst.equals("nylon"))    return harm(f, t, 6, 1.6, false) * exp(-t * 3.2);
  if (inst.equals("folkharp")) return harm(f, t, 4, 2.0, false) * exp(-t * 3.5);
  if (inst.equals("harp"))     return harm(f, t, 5, 1.5, false) * exp(-t * 2.8);
  if (inst.equals("harpsi"))   return harm(f, t, 12, 0.8, false) * exp(-t * 9);
  if (inst.equals("ubass"))    return harm(f, t, 5, 1.4, false) * exp(-t * 5);
  if (inst.equals("strings"))  return (harm(f, t, 8, 1.2, false) + harm(f * 1.004, t, 8, 1.2, false)) * min(1, t / 0.12);
  if (inst.equals("glass"))    return (harm(f, t, 1, 1, false) + 0.25 * harm(f * 2.01, t, 1, 1, false)) * sin(PI * t / dur);
  if (inst.equals("nylon8") || inst.equals("harp8")) return harm(f, t, 9, 1, true) * exp(-t * 2);
  if (inst.equals("pluck"))    return harm(f, t, 5, 1, true) * exp(-t * 28);
  if (inst.equals("sawbass"))  return harm(f, t, 12, 1.1, false) * (0.3 + 0.7 * exp(-t * 18));
  if (inst.equals("sweep")) {
    float env = sin(PI * t / dur);
    return lerp(harm(f, t, 1, 1, false), harm(f, t, 12, 0.9, false), env) * env;
  }
  return harm(f, t, 5, 1.7, true) * min(1, t / 0.06);   // pad
}

float drumVoice(String n, String inst, float t, float len) {
  boolean machine = inst.equals("synth");
  float noise = random(-1, 1);
  if (n.equals("bd")) {
    float low = machine ? 48 : 60, d = machine ? 6 : 14;
    return sin(TWO_PI * (low * t + (machine ? 5 : 3) * (1 - exp(-t * 30)))) * exp(-t * d) * 1.2;
  }
  if (n.equals("sd")) return noise * exp(-t * (machine ? 14 : 22)) * 0.7 + sin(TWO_PI * 190 * t) * exp(-t * 25) * 0.6;
  if (n.equals("hh")) return hiss(t, noise, machine) * exp(-t * 60) * 0.5;
  if (n.equals("oh")) return hiss(t, noise, machine) * exp(-t * 10) * 0.5;
  if (n.equals("scratch")) return (noise * 0.4 + sin(TWO_PI * 40 * sin(t / len * TWO_PI * 1.5)) * 0.6);
  if (n.equals("glass")) return (noise * exp(-t * 9) + sin(TWO_PI * 3170 * t) * exp(-t * 4) * 0.4 + sin(TWO_PI * 4790 * t) * exp(-t * 5) * 0.3);
  return (sin(TWO_PI * 317 * t) + sin(TWO_PI * 811 * t) + sin(TWO_PI * 1393 * t)) * exp(-t * 4) * 0.4 + noise * exp(-t * 25);   // metal
}

float hiss(float t, float noise, boolean machine) {
  return machine ? noise * 0.5 + (sin(TWO_PI * 5400 * t) * sin(TWO_PI * 8100 * t)) : noise;
}
