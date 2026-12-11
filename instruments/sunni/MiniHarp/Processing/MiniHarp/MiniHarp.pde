// ─────────────────────────────────────────────
// MiniHarp.pde   Sunni's touch harp (Music Machine, "Moon to Moon", Chase riff: the call)
//
// Touch string 1 = Loop 1 (bar 1 of the riff), touch string 2 = Loop 2 (bar 2).
// Pair it with MiniHarp.ino on the board (it sends touch1 / touch2).
// No board? Press keys 1 and 2.  Up / down arrows = volume.
//
// This version plays sound with Java's built-in audio (no Sound library needed), so it
// uses the speaker Windows has set as default (your JBL). It needs the data folder next
// to this file with loop1_analog.wav and loop2_analog.wav (Sandi's recorded folk harp).
// Windows: set PORT_NAME to the board's port, e.g. "COM8".
// ─────────────────────────────────────────────

import processing.serial.*;
import javax.sound.sampled.*;
import java.io.File;

final String PORT_NAME = "COM8";
final int BAUD = 115200;

final String[] LOOP_FILES = {"loop1_analog.wav", "loop2_analog.wav"};
final String[] LABELS     = {"Loop 1", "Loop 2"};
final String[] SUBLABELS  = {"bar 1 of the riff", "bar 2 of the riff"};
final String[] CONTROLS   = {"touch string 1  /  key 1", "touch string 2  /  key 2"};
final int N = 2;

Serial port;
Clip[] clips = new Clip[N];
float[] glow = new float[N];       // lights up when a loop starts
boolean[] touching = new boolean[N];
boolean[] keyHeld = new boolean[N];
String status = "";
float gainDb = 0;

void setup() {
  size(900, 520);
  textAlign(CENTER, CENTER);
  for (int i = 0; i < N; i++) clips[i] = loadClip(LOOP_FILES[i]);
  setVolume(-2);   // about the same level as the group sketch (its default volume is 0.8)
  openPort();
}

Clip loadClip(String name) {
  try {
    AudioInputStream in = AudioSystem.getAudioInputStream(new File(dataPath(name)));
    Clip c = AudioSystem.getClip();
    c.open(in);
    in.close();
    return c;
  }
  catch (Exception e) {
    println("Couldn't load " + name + " from the data folder: " + e);
    return null;
  }
}

// start a loop from the beginning (plays once)
void play(int i) {
  glow[i] = 1;
  Clip c = clips[i];
  if (c == null) return;
  c.stop();
  c.setFramePosition(0);
  c.start();
}

void setVolume(float db) {
  for (int i = 0; i < N; i++) {
    Clip c = clips[i];
    if (c != null && c.isControlSupported(FloatControl.Type.MASTER_GAIN)) {
      FloatControl g = (FloatControl) c.getControl(FloatControl.Type.MASTER_GAIN);
      gainDb = constrain(db, g.getMinimum(), g.getMaximum());
      g.setValue(gainDb);
    }
  }
}

// ── board connection ─────────────────────────

void openPort() {
  String[] ports = Serial.list();
  println("Serial ports:");
  printArray(ports);
  for (String n : ports) {
    if (n.equalsIgnoreCase(PORT_NAME)) {
      try {
        port = new Serial(this, n, BAUD);
        port.bufferUntil('\n');
        status = "Board connected on " + n;
        println("Connected to " + n);
      }
      catch (Exception e) {
        status = "Couldn't open " + n + ". Close the Arduino Serial Monitor and run again.";
        println(status);
      }
      return;
    }
  }
  status = PORT_NAME + " not found. Keys 1 and 2 still play.";
  println(status);
}

// words from the board: touch1, touch1_up, touch2, touch2_up (btn1 / btn2 work too)
void serialEvent(Serial p) {
  try {
    String line = p.readStringUntil('\n');
    if (line == null) return;
    line = trim(line);
    if (line.length() == 0) return;
    if (line.startsWith("#")) { println(line); return; }   // board warnings
    handleWord(line);
  }
  catch (Exception e) {
    println("Skipped a garbled line: " + e);
  }
}

void handleWord(String word) {
  boolean up = word.endsWith("_up");
  String w = up ? word.substring(0, word.length() - 3) : word;
  int n = -1;
  if (w.startsWith("touch")) n = int(w.substring(5)) - 1;
  else if (w.startsWith("btn")) n = int(w.substring(3)) - 1;
  if (n < 0 || n >= N) return;
  touching[n] = !up;
  if (!up) play(n);
}

// ── keyboard ─────────────────────────────────

void keyPressed() {
  if (key == CODED) {
    if (keyCode == UP)   setVolume(gainDb + 2);
    if (keyCode == DOWN) setVolume(gainDb - 2);
    return;
  }
  for (int i = 0; i < N; i++) {
    if (key == char('1' + i) && !keyHeld[i]) { keyHeld[i] = true; play(i); }
  }
}

void keyReleased() {
  for (int i = 0; i < N; i++) if (key == char('1' + i)) keyHeld[i] = false;
}

// ── screen ───────────────────────────────────

void draw() {
  background(18, 16, 28);
  fill(235);
  textSize(34);
  text("MiniHarp", width / 2, 50);
  fill(150);
  textSize(15);
  text("Sunni  |  Chase riff: the call  |  folk harp", width / 2, 86);

  for (int i = 0; i < N; i++) {
    float w = 340, h = 270, x = width / 2 + (i == 0 ? -190 : 190), y = 290;
    boolean on = touching[i] || keyHeld[i];
    noStroke();
    fill(lerpColor(color(40, 36, 60), color(255, 190, 90), max(glow[i], on ? 0.7 : 0)));
    rect(x - w / 2, y - h / 2, w, h, 24);
    fill(glow[i] > 0.4 || on ? color(30, 20, 10) : color(235));
    textSize(40);
    text(LABELS[i], x, y - 40);
    textSize(16);
    text(SUBLABELS[i], x, y + 6);
    textSize(14);
    text(CONTROLS[i], x, y + 60);
    glow[i] *= 0.94;
  }

  fill(170);
  textSize(13);
  text(status, width / 2, height - 42);
  fill(110);
  text("Touch a string or press 1 / 2 to play.   Up / down arrows = volume.", width / 2, height - 20);
}
