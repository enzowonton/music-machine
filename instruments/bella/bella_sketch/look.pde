// ─────────────────────────────────────────────
// look.pde   SHARED TAB, same in everyone's sketch. Please don't edit it here.
// Our look: dot grid, a wave that goes from smooth (analog) to square (digital),
// amber = analog, green = digital (same colors as the cue screen).
// ─────────────────────────────────────────────

final color BG      = color(13, 15, 20);
final color PANEL   = color(22, 26, 34);
final color LINE    = color(38, 44, 56);
final color FG      = color(238, 240, 245);
final color MUTED   = color(138, 146, 166);
final color ANALOG  = color(240, 194, 122);
final color DIGITAL = color(95, 227, 161);

PFont big, mid, small;
float mix = 0;        // 0 = analog, 1 = digital, glides between
float energy = 0;
ArrayList<float[]> ripples = new ArrayList<float[]>();   // x, radius, strength
java.util.concurrent.ConcurrentLinkedQueue<float[]> newRipples = new java.util.concurrent.ConcurrentLinkedQueue<float[]>();   // sounds can start from the serial thread

void setupLook() {
  big = createFont("SansSerif.bold", 40);
  mid = createFont("SansSerif.bold", 17);
  small = createFont("SansSerif", 13);
}

color accent() { return lerpColor(ANALOG, DIGITAL, mix); }
float padW() { return (width - 60.0) / max(1, clips.size()); }

void hitVisual(int i) {
  energy = 1;
  newRipples.add(new float[] { 30 + padW() * (i + 0.5), 0, 1 });
}

void drawLook() {
  mix += ((digital ? 1 : 0) - mix) * 0.12;
  boolean on = false;
  for (Clip c : clips) {
    c.glow *= 0.92;
    if (c.looping) { on = true; c.glow = max(c.glow, 0.6); }
  }
  energy = max(energy * 0.95, on ? 0.5 : 0);

  background(BG);
  noStroke();
  float[] nr;
  while ((nr = newRipples.poll()) != null) ripples.add(nr);
  for (int i = ripples.size() - 1; i >= 0; i--) {
    float[] r = ripples.get(i);
    r[1] += 9;  r[2] *= 0.965;
    if (r[2] < 0.03) ripples.remove(i);
  }
  color c = accent();
  for (int x = 30; x < width; x += 30) for (int y = 120; y < 400; y += 30) {
    float g = 0.12;
    for (float[] r : ripples) g += r[2] * constrain(1 - abs(dist(x, y, r[0], 400) - r[1]) / 40, 0, 1);
    g = min(g, 1);
    fill(c, 255 * g);
    ellipse(x, y, 4 + 7 * g, 4 + 7 * g);
  }

  // the wave
  noFill(); stroke(c, 110 + 145 * energy); strokeWeight(3);
  float stack = 1 + mix * 11;
  beginShape();
  for (int x = 30; x <= width - 30; x += 3) {
    float t = x * 0.02 - frameCount * 0.05, y = 0;
    for (int k = 0; k < ceil(stack); k++) y += constrain(stack - k, 0, 1) * sin((2 * k + 1) * t) / (2 * k + 1);
    vertex(x, 255 - y * (14 + 60 * energy));
  }
  endShape();
  noStroke();

  // name + part
  textAlign(LEFT, BASELINE);
  fill(FG); textFont(big); text(PLAYER, 30, 62);
  fill(MUTED); textFont(small); text(PART, 30, 88);
  fill(c); rect(width - 170, 30, 140, 40, 20);
  fill(BG); textFont(mid); textAlign(CENTER, CENTER);
  text(digital ? "DIGITAL" : "ANALOG", width - 100, 48);

  // one tile per control
  float w = padW();
  for (int i = 0; i < clips.size(); i++) {
    Clip k = clips.get(i);
    float x = 30 + w * i + 4;
    fill(lerpColor(PANEL, c, k.glow * 0.75)); stroke(lerpColor(LINE, c, k.glow)); strokeWeight(1.5);
    rect(x, 410, w - 8, 120, 12);
    noStroke();
    fill(FG); textFont(mid); text(str(i + 1), x + (w - 8) / 2, 440);
    textFont(small); textAlign(CENTER, TOP);
    text(k.label, x + 6, 462, w - 20, 60);
    textAlign(CENTER, CENTER);
  }

  fill(MUTED); textFont(small); textAlign(LEFT, CENTER);
  text((port != null ? "board: " + portName : "no board, keyboard mode") + "    1-9 play   M analog/digital   S stop", 30, 570);
  textAlign(RIGHT, CENTER);
  text(BPM + " bpm    volume " + round(volume * 100), width - 30, 570);
}
