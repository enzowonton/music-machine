// ─────────────────────────────────────────────
// enzo_board.ino
// Music Machine: board starter (Adafruit HUZZAH32 / ESP32 Feather)
//
// READ your buttons and knobs
// SEND what happened to Processing over USB (serial, 115200)
//
// One message per line:
//   button pressed   ->  btn1
//   button let go    ->  btn1_up
//   knob turned      ->  knob1:57      (0 to 100)
//
// RECEIVE "flash" from Processing -> LED blinks   // CHANGED
//
// CHANGED (12/1): 6 buttons + 2 LEDs
//   buttons 1-3 = ANALOG half (harpsichord)  -> red LED
//   buttons 4-6 = DIGITAL half (square pluck) -> blue LED
//
// Processing (starter_sketch) RECEIVES these and USES them to play sound.
// ─────────────────────────────────────────────


// ── BUTTONS ──────────────────────────────────
// wire each button: one leg to the pin, the other leg to GND
// (no resistor needed, the board's built-in pullup handles it)

// CHANGED: 6 keys, all on the board's top edge (matches how Enzo wired it, 12/1)
//   1-3 analog:  C (27)  D (33)  Eb (15)
//   4-6 digital: C (32)  D (14)  Eb (22, printed "SCL")
const int NUM_BUTTONS = 6;
const int BUTTON_PINS[NUM_BUTTONS]          = {27, 33, 15, 32, 14, 22};
const char* BUTTON_NAMES[NUM_BUTTONS]       = {"btn1", "btn2", "btn3", "btn4", "btn5", "btn6"};
const int FIRST_DIGITAL = 3;   // buttons from index 3 on (btn4-6) are the digital ones


// ── KNOBS ────────────────────────────────────
// wire each knob (potentiometer): outer legs to 3V and GND, middle leg to the pin
// A2 = GPIO 34, A3 = GPIO 39, A4 = GPIO 36
// heads up: a knob pin with nothing plugged in sends random numbers.
// if you don't have knobs yet, set NUM_KNOBS to 0.

// CHANGED: slider on A2 = volume (knob1). no pitch dial anymore
const int NUM_KNOBS = 1;
const int KNOB_PINS[]                       = {A2};
const char* KNOB_NAMES[]                    = {"knob1"};


// ── LEDS ── CHANGED ──────────────────────────
// each LED: pin -> 220 ohm resistor -> long leg, short leg -> GND
// both LEDs are on the board's top edge, so every wire stays on one side (keytar style)
// red lights while you hold an analog key (1-3), blue while you hold a digital key (4-6).
// when Processing sends "flash", the LED of the side you last pressed blinks.

const int RED_LED  = 13;   // also lights the board's own little red LED
const int BLUE_LED = 23;   // printed "SDA" on the board
const int FLASH_MS = 80;


// ── SETTINGS ─────────────────────────────────

const int DEBOUNCE_MS  = 30;  // ignore button bounce shorter than this
const int KNOB_STEP    = 2;   // only send a knob when it moves at least this much


// ── STATE (you don't need to touch this) ─────

bool lastPressed[NUM_BUTTONS];
unsigned long lastChange[NUM_BUTTONS];
int lastKnob[8];
unsigned long flashUntil = 0;   // CHANGED
bool lastWasDigital = false;    // CHANGED: which side was pressed last
String incoming = "";           // CHANGED


void setup() {
  Serial.begin(115200);

  for (int i = 0; i < NUM_BUTTONS; i++) {
    pinMode(BUTTON_PINS[i], INPUT_PULLUP);
    lastPressed[i] = false;
    lastChange[i] = 0;
  }

  for (int i = 0; i < NUM_KNOBS; i++) {
    lastKnob[i] = -100;  // forces every knob to send once at startup
  }

  pinMode(RED_LED, OUTPUT);   // CHANGED
  pinMode(BLUE_LED, OUTPUT);  // CHANGED

  // CHANGED: red blinks 3 times, then blue blinks 3 times, so you know both are wired right
  for (int i = 0; i < 3; i++) {
    digitalWrite(RED_LED, HIGH); delay(200);
    digitalWrite(RED_LED, LOW);  delay(200);
  }
  for (int i = 0; i < 3; i++) {
    digitalWrite(BLUE_LED, HIGH); delay(200);
    digitalWrite(BLUE_LED, LOW);  delay(200);
  }
}


void loop() {
  readButtons();
  readKnobs();
  receiveFromProcessing();  // CHANGED
  updateLed();              // CHANGED
  // no delay() here: the board checks the controls as fast as it can, so the sound starts right away
}


// ── READ + SEND: BUTTONS ─────────────────────

void readButtons() {
  for (int i = 0; i < NUM_BUTTONS; i++) {
    // READ: pullup means LOW = pressed
    bool pressed = digitalRead(BUTTON_PINS[i]) == LOW;

    if (pressed != lastPressed[i] && millis() - lastChange[i] > DEBOUNCE_MS) {
      lastPressed[i] = pressed;
      lastChange[i] = millis();

      // SEND
      if (pressed) {
        lastWasDigital = (i >= FIRST_DIGITAL);   // CHANGED
        Serial.println(BUTTON_NAMES[i]);
      } else {
        Serial.print(BUTTON_NAMES[i]);
        Serial.println("_up");
      }
    }
  }
}


// ── READ + SEND: KNOBS ───────────────────────

void readKnobs() {
  for (int i = 0; i < NUM_KNOBS; i++) {
    // READ: average a few readings so the number doesn't jitter
    long total = 0;
    for (int s = 0; s < 8; s++) total += analogRead(KNOB_PINS[i]);
    int raw = total / 8;                    // 0 to 4095
    int value = map(raw, 0, 4095, 0, 100);  // 0 to 100

    // SEND only when it really moved
    if (abs(value - lastKnob[i]) >= KNOB_STEP) {
      lastKnob[i] = value;
      Serial.print(KNOB_NAMES[i]);
      Serial.print(":");
      Serial.println(value);
    }
  }
}


// ── RECEIVE + LIGHT: LED ── CHANGED ──────────

void receiveFromProcessing() {
  while (Serial.available() > 0) {
    char c = Serial.read();
    if (c == '\n') {
      incoming.trim();
      if (incoming == "flash") flashUntil = millis() + FLASH_MS;
      incoming = "";
    } else {
      incoming += c;
    }
  }
}

void updateLed() {
  bool analogHeld = false, digitalHeld = false;
  for (int i = 0; i < NUM_BUTTONS; i++) {
    if (!lastPressed[i]) continue;
    if (i < FIRST_DIGITAL) analogHeld = true;
    else digitalHeld = true;
  }
  bool flashing = millis() < flashUntil;
  digitalWrite(RED_LED,  (analogHeld  || (flashing && !lastWasDigital)) ? HIGH : LOW);
  digitalWrite(BLUE_LED, (digitalHeld || (flashing &&  lastWasDigital)) ? HIGH : LOW);
}
