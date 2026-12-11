// ─────────────────────────────────────────────
// board.pde   SHARED TAB, same in everyone's sketch. Please don't edit it here.
// RECEIVE words from your board (USB, 115200), then USE them.
//   btn1 / touch1 ...    press clip 1, 2, 3 ...     btn1_up = let go
//   switch               flip analog <-> digital
//   knob1:57             only does something if you name it in your settings
// Keyboard: 1-9 = your controls, M = analog/digital, up/down = volume, S = stop
// ─────────────────────────────────────────────
import processing.serial.*;
import java.util.concurrent.ConcurrentLinkedQueue;

Serial port;
String portName = "";
boolean[] keysDown = new boolean[256];

void setup() {
  size(900, 600);
  master = new Sound(this);
  setVolume(volume);
  mySounds();          // in your own tab
  setupLook();
  connectToBoard();
}

void draw() {
  drawLook();
}

void handleMessage(String msg) {
  for (String part : split(msg, ',')) {
    part = trim(part);
    int colon = part.indexOf(':');
    if (colon > 0) handleValue(part.substring(0, colon), float(part.substring(colon + 1)));
    else handleWord(part);
  }
}

void handleWord(String word) {
  if (word.equals("switch") || (word.equals(MODE_BUTTON) && word.length() > 0)) { setDigital(!digital); return; }
  boolean up = word.endsWith("_up");
  String w = up ? word.substring(0, word.length() - 3) : word;
  int n = -1;
  if (w.startsWith("btn"))   n = int(w.substring(3)) - 1;
  if (w.startsWith("touch")) n = int(w.substring(5)) - 1;
  if (n < 0 || n >= clips.size()) return;
  if (up) clips.get(n).release();
  else    clips.get(n).press();
}

void handleValue(String name, float v) {
  if (Float.isNaN(v)) return;   // garbled line
  if (name.equals(VOLUME_KNOB)) setVolume(v / 100);
  if (name.equals(MODE_KNOB)) {          // left = analog, right = digital
    if (v > 60) setDigital(true);
    if (v < 40) setDigital(false);
  }
}

// plays the sound the moment the word arrives, instead of waiting for the next draw()
void serialEvent(Serial p) {
  try {
    String line = p.readStringUntil('\n');
    if (line != null && trim(line).length() > 0) handleMessage(trim(line));
  }
  catch (Exception e) {
    println("Skipped a garbled line: " + e);   // keeps serialEvent alive
  }
}

void sendToBoard(String word) {
  if (port != null) port.write(word + "\n");
}

void connectToBoard() {
  String[] ports = Serial.list();
  println("Serial ports:");
  printArray(ports);
  int pick = PORT_INDEX;
  // Zitlali's Windows laptop: the board is on COM7
  for (int i = 0; pick < 0 && i < ports.length; i++) if (ports[i].equals("COM7")) pick = i;
  for (int i = 0; pick < 0 && i < ports.length; i++) {
    String n = ports[i].toLowerCase();
    if (n.contains("cu.usbserial") || n.contains("cu.slab") || n.contains("cu.wchusbserial") || n.contains("cu.usbmodem")) pick = i;
  }
  if (pick < 0 && ports.length > 0 && ports[ports.length - 1].startsWith("COM")) pick = ports.length - 1;
  if (pick < 0 || pick >= ports.length) { println("No board found, keyboard mode."); return; }
  try {
    port = new Serial(this, ports[pick], 115200);
    port.bufferUntil('\n');
    portName = ports[pick];
    println("Connected to " + portName);
  }
  catch (Exception e) {
    port = null;
    println("Couldn't open " + ports[pick] + ". Close Arduino's Serial Monitor and run again.");
  }
}

void keyPressed() {
  if (key == CODED) {
    if (keyCode == UP)   setVolume(volume + 0.05);
    if (keyCode == DOWN) setVolume(volume - 0.05);
    return;
  }
  if (key >= 256 || keysDown[key]) return;
  keysDown[key] = true;
  if (key >= '1' && key <= '9') handleMessage("btn" + key);
  if (key == 'm' || key == 'M') setDigital(!digital);
  if (key == 's' || key == 'S') stopAll();
}

void keyReleased() {
  if (key == CODED || key >= 256) return;
  keysDown[key] = false;
  if (key >= '1' && key <= '9') handleMessage("btn" + key + "_up");
}
