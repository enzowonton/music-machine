// ─────────────────────────────────────────────
// therese_board.ino (potato version, sent by Therese 12/8)
// Music Machine: 7 potatoes as touch pads (Adafruit HUZZAH32 / ESP32 Feather)
//
// READ your potatoes (touch) and knobs
// SEND what happened to Processing over USB (serial, 115200)
//
// One message per line:
//   potato touched   ->  touch1
//   potato let go    ->  touch1_up
//   knob turned      ->  knob1:57      (0 to 100)
//
// Potato 1-4 = ch1-ch4, potato 5-7 = end1-end3 (same order as mySounds()).
// IMPORTANT: don't touch the potatoes for the first second after the board
// starts (or after you press reset). That's when it learns what "not touched" looks like.
// ─────────────────────────────────────────────


// ── POTATOES ─────────────────────────────────
// wire each potato: ONE wire from the pin to a nail / paperclip stuck in the potato.
// nothing goes to GND or 3V. potatoes must not touch each other.

const int NUM_TOUCH = 7;
const int TOUCH_PINS[NUM_TOUCH]       = {14, 32, 15, 33, 27, 12, 4};   // 4 = the pin labeled A5
const char* TOUCH_NAMES[NUM_TOUCH]    = {"touch1", "touch2", "touch3", "touch4",
                                         "touch5", "touch6", "touch7"};


// ── KNOBS ────────────────────────────────────
// wire each knob (potentiometer): outer legs to 3V and GND, middle leg to the pin
// A2 = GPIO 34, A3 = GPIO 39
// if you don't have knobs plugged in, set NUM_KNOBS to 0.

const int NUM_KNOBS = 0;
const int KNOB_PINS[]                 = {A2, A3};
const char* KNOB_NAMES[]              = {"knob1", "knob2"};


// ── SETTINGS ─────────────────────────────────

const float PRESS_AT   = 0.85;  // touched when the reading drops below 85% of resting
const float RELEASE_AT = 0.92;  // let go when it comes back above 92%
const int   KNOB_STEP  = 2;     // only send a knob when it moves at least this much
const bool  SHOW_RAW   = false; // true = print touch numbers (to tune PRESS_AT in Serial Monitor)


// ── STATE (you don't need to touch this) ─────

float baseline[NUM_TOUCH];
bool touched[NUM_TOUCH];
int lastKnob[8];
unsigned long lastRaw = 0;


int readTouch(int pin) {
  long total = 0;
  for (int s = 0; s < 4; s++) total += touchRead(pin);
  return total / 4;
}


void setup() {
  Serial.begin(115200);
  delay(500);

  // learn each potato's resting number (hands off!)
  for (int i = 0; i < NUM_TOUCH; i++) {
    long total = 0;
    for (int s = 0; s < 32; s++) total += touchRead(TOUCH_PINS[i]);
    baseline[i] = total / 32.0;
    touched[i] = false;
  }

  for (int i = 0; i < NUM_KNOBS; i++) {
    lastKnob[i] = -100;  // forces every knob to send once at startup
  }
}


void loop() {
  readPotatoes();
  readKnobs();
}


// ── READ + SEND: POTATOES ────────────────────

void readPotatoes() {
  for (int i = 0; i < NUM_TOUCH; i++) {
    // READ: on the ESP32 the number goes DOWN when you touch
    int v = readTouch(TOUCH_PINS[i]);

    if (!touched[i] && v < baseline[i] * PRESS_AT) {
      touched[i] = true;
      Serial.println(TOUCH_NAMES[i]);            // SEND
    }
    else if (touched[i] && v > baseline[i] * RELEASE_AT) {
      touched[i] = false;
      Serial.print(TOUCH_NAMES[i]);              // SEND
      Serial.println("_up");
    }

    // slowly follow drift (potatoes dry out, cables move) while nobody touches
    if (!touched[i]) baseline[i] = baseline[i] * 0.995 + v * 0.005;
  }

  // tuning help: prints like  raw1:38,raw2:41,...  (Processing ignores these)
  if (SHOW_RAW && millis() - lastRaw > 200) {
    lastRaw = millis();
    for (int i = 0; i < NUM_TOUCH; i++) {
      Serial.print("raw"); Serial.print(i + 1); Serial.print(":");
      Serial.print(readTouch(TOUCH_PINS[i]));
      Serial.print(i < NUM_TOUCH - 1 ? "," : "\n");
    }
  }
}


// ── READ + SEND: KNOBS ───────────────────────

void readKnobs() {
  for (int i = 0; i < NUM_KNOBS; i++) {
    long total = 0;
    for (int s = 0; s < 8; s++) total += analogRead(KNOB_PINS[i]);
    int raw = total / 8;                    // 0 to 4095
    int value = map(raw, 0, 4095, 0, 100);  // 0 to 100

    if (abs(value - lastKnob[i]) >= KNOB_STEP) {
      lastKnob[i] = value;
      Serial.print(KNOB_NAMES[i]);
      Serial.print(":");
      Serial.println(value);
    }
  }
}
