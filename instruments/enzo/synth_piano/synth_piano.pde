// ─────────────────────────────────────────────
// synth_piano.pde
// Music Machine: Enzo's synth piano (pluck arp part)
//
// The strudel line this plays:
//   note("<[c5*16] [d5*16] [d#5*16] [d5*16]>").s("square").lpf(2000).decay(0.08).sustain(0)
//   = 4 bars, one note per bar, plucked in 16ths: C, D, Eb, D
//
// HOW TO PLAY IT: hold a key and it plucks that note in 16ths at 125 bpm.
//   bar 1: hold 1 (C)   bar 2: hold 2 (D)   bar 3: hold 3 (Eb)   bar 4: hold 2 (D)
//   the 16 dots on screen count the plucks so you know when to switch
//
// RECEIVE messages from enzo_board over USB (serial, 115200)
//   btn1 .. btn3     ->  C5, D5, Eb5 (btn4 / btn5 do nothing right now)
//   knob1:0..100     ->  volume (the slider)
// To the board:
//   flash            ->  LED blinks on every pluck
//
// No board plugged in? It still runs. Use the keyboard:
//   1 .. 3           ->  the 3 keys
//   up / down        ->  volume
//
// Needs the Sound library: Sketch > Import Library > Manage Libraries > "Sound"
// The Chase bass version of this sketch is saved in ../synth_piano_chase_bass
// ─────────────────────────────────────────────

import processing.sound.*;
import processing.serial.*;
import java.util.concurrent.ConcurrentLinkedQueue;


// ── SHARED SETTINGS (ask in Discord before changing) ──

final int BPM = 125;   // our tempo, key is C minor (Chase by Giorgio Moroder)


// ── YOUR SETTINGS ────────────────────────────

// the 3 keys, low to high. MIDI numbers: 72 = C5, 74 = D5, 75 = Eb5 (d#5 in strudel)
final int NUM_KEYS = 3;
final int[]    KEY_NOTES  = {72, 74, 75};
final String[] KEY_LABELS = {"C", "D", "Eb"};

// plucks per beat: 4 = 16th notes (the *16 per bar in strudel)
final int STEPS_PER_BEAT = 4;
final int STEPS_PER_BAR  = 16;

// .lpf(2000): how bright the square wave is. lower = darker
final float FILTER_CUTOFF = 2000;

// .decay(0.08).sustain(0): each pluck fades to silence in this many seconds
final float DECAY = 0.08;   // try 0.04 (tighter) to 0.2 (longer)

// leave as -1 to auto-find the board. if it picks the wrong port,
// look at the list printed in the console and put that number here.
final int PORT_INDEX = -1;


// ── SOUND ────────────────────────────────────

Sound master;
SqrOsc square;      // .s("square")
LowPass filter;     // .lpf(2000)

float volume = 0.8;          // slider
volatile int playing = -1;   // which key is sounding, -1 = none
boolean[] held = new boolean[NUM_KEYS];

// the clock runs on its own thread so the 16ths stay steady
volatile int pluckCount = 0;   // goes up by 1 every pluck
volatile int stepInBar = -1;   // 0..15, which pluck of the bar we're on
volatile float amp = 0;        // how loud the pluck is right now (for the visuals)
int pluckCountSeen = 0;        // draw() compares this to pluckCount


// ── SERIAL ───────────────────────────────────

Serial port;
String portName = "";
ConcurrentLinkedQueue<String> inbox = new ConcurrentLinkedQueue<String>();


// ── VISUALS ──────────────────────────────────

float[] glow = new float[NUM_KEYS];
float volumeShown = 80;
float wavePhase = 0;
ArrayList<Ripple> ripples = new ArrayList<Ripple>();
color[] keyColors;


void setup() {
  size(1000, 620);
  pixelDensity(displayDensity());
  textFont(createFont("Helvetica-Bold", 20));

  keyColors = new color[] {
    color(80, 140, 255),   // C   blue
    color(220, 90, 220),   // D   pink
    color(255, 160, 40)    // Eb  amber
  };

  master = new Sound(this);
  master.volume(volume);

  square = new SqrOsc(this);
  square.amp(0);
  square.play();

  filter = new LowPass(this);
  filter.process(square, FILTER_CUTOFF);

  connectToBoard();
  thread("clock");
}


void draw() {
  // RECEIVE: everything that came in since last frame
  String msg;
  while ((msg = inbox.poll()) != null) handleMessage(msg);

  // a new pluck happened since last frame: ripple + LED
  if (pluckCount != pluckCountSeen) {
    pluckCountSeen = pluckCount;
    int p = playing;
    if (p >= 0) {
      ripples.add(new Ripple(keyCenterX(p), keyTopY(), keyColors[p]));
      sendToBoard("flash");
      glow[p] = 1;
    }
  }

  for (int i = 0; i < NUM_KEYS; i++) {
    if (!held[i]) glow[i] *= 0.88;
    else glow[i] = max(glow[i] * 0.9, 0.55);   // held keys stay lit, flash on each pluck
  }

  background(12, 12, 18);
  drawWave();
  drawRipples();
  drawNoteName();
  drawStepDots();
  drawKeys();
  drawStatus();
}


// ── CLOCK (runs on its own thread) ───────────
// plucks every 16th while a key is held, and shapes each pluck:
// instant attack, then straight down to silence over DECAY seconds

void clock() {
  double stepMs = 60000.0 / BPM / STEPS_PER_BEAT;   // 120 ms at 125 bpm
  double nextStep = 0;
  double pluckStart = -1;
  boolean wasPlaying = false;

  while (true) {
    double now = System.nanoTime() / 1e6;
    int p = playing;

    if (p >= 0) {
      if (!wasPlaying) {          // first key down: pluck right away, start counting the bar
        nextStep = now;
        stepInBar = -1;
        wasPlaying = true;
      }
      if (now >= nextStep) {
        square.freq(midiToFreq(KEY_NOTES[p]));
        pluckStart = now;
        stepInBar = (stepInBar + 1) % STEPS_PER_BAR;
        pluckCount++;
        nextStep += stepMs;
        if (now - nextStep > stepMs) nextStep = now + stepMs;   // fell behind, catch up
      }
    } else if (wasPlaying) {
      wasPlaying = false;
      stepInBar = -1;
    }

    // the pluck shape (.decay(0.08).sustain(0))
    float a = 0;
    if (pluckStart >= 0) {
      double t = (now - pluckStart) / 1000.0;
      if (t < 0.002)      a = (float) (t / 0.002);            // 2 ms fade in so it doesn't click
      else if (t < DECAY) a = (float) (1 - (t - 0.002) / (DECAY - 0.002));
    }
    amp = a;
    square.amp(a * 0.35);   // square waves are loud, keep it under the others

    delay(1);
  }
}


float midiToFreq(int midi) {
  return 440 * pow(2, (midi - 69) / 12.0);
}


// ── RECEIVE ──────────────────────────────────

void serialEvent(Serial p) {
  String line = p.readStringUntil('\n');
  if (line == null) return;
  line = trim(line);
  if (line.length() > 0) inbox.add(line);
}


void handleMessage(String msg) {
  // values look like "knob1:57", words look like "btn1" or "btn1_up"
  if (msg.indexOf(':') > 0) {
    String[] nv = split(msg, ':');
    handleValue(nv[0], float(nv[1]));
  } else {
    handleWord(msg);
  }
}


// ── USE: KEYS ────────────────────────────────

void handleWord(String word) {
  if (!word.startsWith("btn")) return;

  boolean up = word.endsWith("_up");
  String num = up ? word.substring(3, word.length() - 3) : word.substring(3);
  int i = int(num) - 1;
  if (i < 0 || i >= NUM_KEYS) return;

  if (!up) {
    held[i] = true;
    playing = i;   // switching keys mid-bar keeps the 16ths in time
  } else {
    held[i] = false;
    if (i == playing) playing = lastHeldKey();   // go back to another held key, or stop
  }
}


int lastHeldKey() {
  for (int i = NUM_KEYS - 1; i >= 0; i--) if (held[i]) return i;
  return -1;
}


// ── USE: SLIDER ──────────────────────────────

void handleValue(String name, float value) {
  if (Float.isNaN(value)) return;
  if (name.equals("knob1")) {
    volumeShown = value;
    volume = value / 100.0;
    master.volume(volume);
  }
}


// ── SEND (laptop -> board) ───────────────────

void sendToBoard(String word) {
  if (port != null) port.write(word + "\n");
}


// ── SCREEN ───────────────────────────────────

// layout of the 3 big keys
float keysLeft()     { return 60; }
float keyWidth()     { return (width - 120) / (float) NUM_KEYS; }
float keyTopY()      { return 330; }
float keyHeight()    { return 200; }
float keyCenterX(int i) { return keysLeft() + keyWidth() * i + keyWidth() / 2; }


// a square wave across the top, jumps with every pluck
void drawWave() {
  int p = playing;
  color c = p >= 0 ? keyColors[p] : color(90, 90, 110);
  float level = max(amp, 0.04);
  float cycles = p >= 0 ? map(KEY_NOTES[p], 72, 75, 6, 7.5) : 6;
  wavePhase += 0.03;

  noFill();
  strokeWeight(3);
  stroke(red(c), green(c), blue(c), 60 + 195 * amp);
  beginShape();
  float lastY = 0;
  for (float x = 40; x <= width - 40; x += 2) {
    float t = (x - 40) / (width - 80) * cycles + wavePhase;
    float sq = (t - floor(t)) < 0.5 ? 1 : -1;   // square: flat top, flat bottom
    float y = sq * 60 * level;
    if (x > 40 && y != lastY) vertex(x, 140 + lastY);   // straight up / down edges
    vertex(x, 140 + y);
    lastY = y;
  }
  endShape();
  noStroke();
}


// the note you're playing, big in the middle
void drawNoteName() {
  int p = playing;
  if (p < 0) return;
  textAlign(CENTER, CENTER);
  fill(keyColors[p]);
  textSize(46);
  text(KEY_LABELS[p], width / 2, 228);
}


// 16 dots = one bar of 16ths. switch keys after the last one
void drawStepDots() {
  int s = stepInBar;
  int p = playing;
  color c = p >= 0 ? keyColors[p] : color(255);
  float spacing = 26;
  float startX = width / 2 - spacing * (STEPS_PER_BAR - 1) / 2;
  for (int i = 0; i < STEPS_PER_BAR; i++) {
    float x = startX + i * spacing;
    boolean lit = s >= 0 && i <= s;
    if (lit) fill(c, i == s ? 255 : 140);
    else fill(255, i % 4 == 0 ? 50 : 25);   // every 4th dot a bit brighter = the beat
    ellipse(x, 280, i == s ? 13 : 9, i == s ? 13 : 9);
  }
}


void drawKeys() {
  textAlign(CENTER, CENTER);
  textSize(12);
  fill(255, 90);
  text("PLUCK ARP  ·  HOLD 1, 2, 3, 2  ·  ONE BAR EACH", width / 2, keyTopY() - 18);

  for (int i = 0; i < NUM_KEYS; i++) {
    float x = keysLeft() + keyWidth() * i + 6;
    float w = keyWidth() - 12;
    float y = keyTopY();
    float h = keyHeight();
    float g = glow[i];
    float press = held[i] ? 6 : 0;   // key dips when pressed
    color c = keyColors[i];

    // glow behind the key
    for (int r = 4; r > 0; r--) {
      fill(red(c), green(c), blue(c), 18 * g);
      rect(x - r * 6, y - r * 6 + press, w + r * 12, h + r * 12, 18 + r * 4);
    }

    // the key itself: ivory that tints toward its color when lit
    fill(lerpColor(color(235, 232, 222), c, 0.7 * g));
    rect(x, y + press, w, h, 14);

    // a thin shadow line at the bottom like a real key
    fill(0, 60);
    rect(x, y + h - 10 + press, w, 10, 0, 0, 14, 14);

    // label
    fill(lerpColor(color(40, 40, 50), color(255), g));
    textAlign(CENTER, CENTER);
    textSize(44);
    text(KEY_LABELS[i], x + w / 2, y + h / 2 - 10 + press);
    textSize(14);
    fill(lerpColor(color(110), color(255, 220), g));
    text("" + (i + 1), x + w / 2, y + h - 32 + press);
  }
}


void drawRipples() {
  for (int i = ripples.size() - 1; i >= 0; i--) {
    Ripple r = ripples.get(i);
    r.update();
    r.display();
    if (r.isDead()) ripples.remove(i);
  }
}


void drawStatus() {
  textAlign(LEFT, CENTER);
  textSize(13);
  fill(255, 150);
  String status = port != null ? "board: " + portName : "no board, keyboard mode (1-3 keys, up/down volume)";
  text(status, 40, height - 40);
  text(BPM + " bpm  ·  C minor  ·  pluck arp in 16ths", 40, height - 20);

  // volume slider readout
  textAlign(RIGHT, CENTER);
  fill(255, 150);
  text("volume", width - 250, height - 34);
  fill(255, 30);
  rect(width - 230, height - 40, 190, 12, 6);
  fill(255, 200);
  rect(width - 230, height - 40, 190 * volumeShown / 100.0, 12, 6);
}


// ── CONNECT ──────────────────────────────────

void connectToBoard() {
  String[] ports = Serial.list();
  println("Serial ports:");
  printArray(ports);

  int pick = PORT_INDEX;
  if (pick < 0) {
    for (int i = 0; i < ports.length; i++) {
      String n = ports[i].toLowerCase();
      if (n.contains("cu.usbserial") || n.contains("cu.slab") ||
          n.contains("cu.wchusbserial") || n.contains("cu.usbmodem")) {
        pick = i;
        break;
      }
    }
    if (pick < 0 && ports.length > 0 && ports[ports.length - 1].startsWith("COM")) {
      pick = ports.length - 1;
    }
  }

  if (pick < 0 || pick >= ports.length) {
    println("No board found, running in keyboard mode.");
    return;
  }

  try {
    port = new Serial(this, ports[pick], 115200);
    port.bufferUntil('\n');
    portName = ports[pick];
    println("Connected to " + portName);
  }
  catch (Exception e) {
    port = null;
    println("Couldn't open " + ports[pick] + ". Is Arduino's Serial Monitor open? Close it and run again.");
  }
}


// ── KEYBOARD MODE ────────────────────────────

boolean[] keysDown = new boolean[256];

void keyPressed() {
  if (key == CODED) {
    if (keyCode == UP)   handleMessage("knob1:" + int(constrain(volumeShown + 5, 0, 100)));
    if (keyCode == DOWN) handleMessage("knob1:" + int(constrain(volumeShown - 5, 0, 100)));
    return;
  }
  if (key >= 256 || keysDown[key]) return;   // ignore key repeat
  keysDown[key] = true;
  if (key >= '1' && key <= '3') handleMessage("btn" + key);
}

void keyReleased() {
  if (key == CODED || key >= 256) return;
  keysDown[key] = false;
  if (key >= '1' && key <= '3') handleMessage("btn" + key + "_up");
}


// ── RIPPLE (one per pluck) ───────────────────

class Ripple {
  float x, y, size = 20, life = 160;
  color c;

  Ripple(float x, float y, color c) {
    this.x = x; this.y = y; this.c = c;
  }

  void update() { size += 10; life -= 8; }

  void display() {
    noFill();
    stroke(red(c), green(c), blue(c), life);
    strokeWeight(2);
    ellipse(x, y, size, size * 0.6);
    noStroke();
  }

  boolean isDead() { return life <= 0; }
}
