// ─────────────────────────────────────────────
// MiniHarp.ino
// Music Machine: Sunni's touch strings (Adafruit HUZZAH32 / ESP32 Feather)
//
// Two metal strings (wire, thread, foil, a spoon...) each run to one touch pin.
// Touch a string and the board sends the word the group's sketch expects:
//   touched  ->  touch1        let go  ->  touch1_up
//   touched  ->  touch2        let go  ->  touch2_up
// In sunni_sketch: touch1 plays Loop 1 (bar 1 of the riff), touch2 plays Loop 2 (bar 2).
//
// WIRING: one jumper wire from each string to its pin. No 3V or GND wire needed.
//   touch1 string -> pin A5 (GPIO 4)
//   touch2 string -> pin 27 (GPIO 27)
// Don't use pins 12 or 15 for this (they are boot pins).
//
// UPLOAD: Tools > Board > esp32 > Adafruit ESP32 Feather, Port = your CP210x COM port.
//         If the upload times out, set Tools > Upload Speed to 115200.
// START-UP: don't touch the strings for the first 2 seconds after power or reset.
//
// SERIAL MONITOR (115200 baud) helpers: type r then Enter = show the raw sensor numbers
// (type r again to go back). Type c then Enter = relearn the resting values (hands off).
// Close the Serial Monitor before you run Processing.
// ─────────────────────────────────────────────

const int NUM_TOUCH = 2;
const int TOUCH_PINS[NUM_TOUCH]    = {4, 27};
const char* TOUCH_NAMES[NUM_TOUCH] = {"touch1", "touch2"};

// A touch counts when the reading drops below this share of its resting value.
// Jumpy / plays by itself? make it smaller (0.6). Doesn't notice touches? make it bigger (0.85).
const float SENSITIVITY = 0.75;

float baseline[NUM_TOUCH];
bool touched[NUM_TOUCH];
bool showRaw = false;

void calibrate() {
  // The touch sensors can read 0 or junk for the first moments, so read and throw those away.
  for (int s = 0; s < 30; s++) {
    for (int i = 0; i < NUM_TOUCH; i++) touchRead(TOUCH_PINS[i]);
    delay(20);
  }
  for (int i = 0; i < NUM_TOUCH; i++) {
    long total = 0;
    for (int s = 0; s < 20; s++) {
      total += touchRead(TOUCH_PINS[i]);
      delay(5);
    }
    baseline[i] = total / 20.0f;
    touched[i] = false;
    if (baseline[i] < 5) {
      // Lines starting with # are ignored by the Processing sketch; you'll see them in Serial Monitor.
      Serial.print("# WARNING: ");
      Serial.print(TOUCH_NAMES[i]);
      Serial.println(" reads about 0. Check Tools > Board (Adafruit ESP32 Feather) and the esp32 package version.");
    }
  }
}

void setup() {
  Serial.begin(115200);
  delay(1000);
  calibrate();
}

void loop() {
  while (Serial.available()) {
    char ch = Serial.read();
    if (ch == 'r') showRaw = !showRaw;
    if (ch == 'c') calibrate();
  }

  for (int i = 0; i < NUM_TOUCH; i++) {
    int reading = touchRead(TOUCH_PINS[i]);   // lower number = being touched

    if (showRaw) {
      Serial.print(reading);
      Serial.print(i < NUM_TOUCH - 1 ? "\t" : "\n");
      continue;
    }

    // a touch needs to drop below SENSITIVITY; letting go needs to rise a bit above it
    bool isTouched = touched[i]
      ? reading < baseline[i] * min(SENSITIVITY + 0.1f, 0.95f)
      : reading < baseline[i] * SENSITIVITY;

    if (isTouched && !touched[i]) {
      Serial.println(TOUCH_NAMES[i]);
    } else if (!isTouched && touched[i]) {
      Serial.print(TOUCH_NAMES[i]);
      Serial.println("_up");
    }
    touched[i] = isTouched;
  }
  delay(showRaw ? 200 : 10);
}
