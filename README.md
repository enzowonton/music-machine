# Music Machine code

Optional code for our IXD 360 Music Machine. Use all of it, some of it, or none of it.

## Pick what works for you

- **Already have code? Totally fine, keep using it.** You don't need to download or change anything. Just check your bars on Sandi's cue screen or in your folder's README.
- **Want prewritten code?** Your folder in `instruments/` has a Processing sketch set up with your part for the song, all with one matching look. Use it as is or change whatever you want.
- **Want a mix?** Take whatever pieces help. Work in a copy so your own version stays safe.

**How it works:** you press, touch or turn something → your ESP32 (HUZZAH32) reads it → sends a word over USB → Processing on your laptop plays the sound. Every instrument is its own loop, no networking between us.

**The show:** Moon to Moon, Analog / Digital. Liana's real guitar opens, the machines take over, and it comes back to the guitar.


## New to GitHub? Start here

**What this page is:** a shared folder for our code, like a Google Drive folder. You're reading the README, the instructions for the folder. The list of folders and files is above this.

**Get the code:**
1. Click the green **Code** button near the top of this page
2. Click **Download ZIP**
3. Unzip it (double-click it on a Mac)

**If you want the prewritten code, open:** only your own folder, `instruments/your-name/`. You'll get everyone's folders in the ZIP, and that's normal. Ignore the rest, and don't worry, changing your copy can't mess up anyone else's.

**What's in your folder:**
- `your-name_sketch/your-name_sketch.pde` – the laptop part. Open it in Processing and hit Run. No board needed to try it.
- `your-name_board/your-name_board.ino` – the board part. Open it in Arduino IDE and upload it to your HUZZAH32.
- `README.md` – your bars and how the prewritten controls work

**Sending your code back (optional):** if you want your own version on here, send your files to Enzo on Discord. You don't need a GitHub account.

**Getting updates:** only if you're using the prewritten code. If we post that it changed, download the ZIP again. Copy your own files out first so you don't lose your changes.

**Just want to look?** Click any folder or file on this page to open it. Nothing you click here changes anything.

## What's in here

- **board/starter_board** – 4 buttons + 2 knobs. Start here if you're not sure.
- **board/touch_board** – turns fruit, foil, water, spoons, whatever, into keys (7 touch pins, no extra parts)
- **board/led_starter** – LED that lights on a button, dims with a knob, and flashes when Processing plays a sound
- **processing/starter_sketch** – plays drum samples on buttons, notes in our shared key on touches, knobs do volume + pitch. Runs with no board too, keyboard test mode.
- **processing/visuals_starter** – big screen visuals from our deck: glowing dot grid, a wave that goes from smooth (analog) to square (digital), ripples on every hit
- **instruments/** – everyone's own folder, already set up with their part if they want it

## Set up once

**Arduino IDE**
- Download Arduino IDE 2 from arduino.cc
- Settings → Additional boards manager URLs → paste `https://espressif.github.io/arduino-esp32/package_esp32_index.json`
- Boards Manager → search `esp32` → install **esp32 by Espressif**
- Tools → Board → esp32 → **Adafruit ESP32 Feather**

**Processing**
- Download Processing 4 from processing.org
- Sketch → Import Library → Manage Libraries → search **Sound** → install

## Try it with no board

- Open your own `instruments/your-name/your-name_sketch/your-name_sketch.pde` and hit Run
- Number keys = your controls, **M** = analog/digital, up/down = volume, **S** = stop
- If you hear sound, your laptop's ready

## Hook up your board

- Plug in the HUZZAH32, open one of the board sketches, pick the port under Tools → Port (usually has `usbserial` in the name), Upload
- Open Serial Monitor at **115200** and press stuff. You should see `btn1`, `knob1:57`, etc.
- **Close Serial Monitor**, then run your sketch. Only one app can use the port at a time.
- Wiring notes are at the top of each board file

## Make it yours

- If you're using the prewritten sketch, the tab with your name is the only one you need to edit. `mySounds()` lists your controls in order: the first is `btn1` or `touch1`, and so on.
- Using your own code? Keep it how it is. Enzo can add it here or help combine it with this, only if you want.

## Message format

This is what the prewritten code uses. If your own board and sketch already talk to each other, you don't need to change them.

Board sends one line per thing that happened, at 115200:
- **Button / touch:** a word, like `btn1` or `touch3`. Let go sends `btn1_up`.
- **Knob / sensor:** `name:value`, 0 to 100, like `knob1:57`
- **More than one value:** comma separated, like `LR:40,UD:80`
- **Laptop → board:** the sketch sends `flash` every time a sound plays (led_starter uses it)

## How the show works

1. Everyone opens Sandi's cue screen (the link is in Discord) and signs in, and picks their name.
2. Open your Processing sketch too, yours or the prewritten one. Only Sandi presses Start.
3. Every cue screen counts in together and tells you when to play. **You still play your own part.** The cue screen doesn't start or control your Processing sketch.
4. During bars 33–34, change to your digital sounds. In the prewritten sketches, press **M** or use your switch, and the new sound starts with the next thing you play. In your own code, do it however you set it up. Devin, Bella and Daniel play again as early as bar 35.
5. Turn on "Set time automatically" on your laptop so the screens line up. Click is for earbuds. Leave Guide track off for the real show.

## Shared settings

- **Tempo:** 125 bpm. Don't change it on your own, ask in Discord.
- **The look (prewritten sketches):** `look.pde`, `board.pde` and `sound.pde` are identical in everyone's sketch so they look like one group. Using your own visuals is fine too. Enzo: the masters are in `shared/`, run `shared/sync.sh` after changing them.
- **Sounds:** Sandi's recordings (12/2) are in each prewritten sketch's `data` folder. Missing ones fall back to stand-ins. Swap in your own the same way (how is at the top of `sound.pde`).

## Song

**Moon to Moon**: 125 bpm, 76 bars, about 2:26. Analog sounds first, digital sounds in the second part, then back to Liana's guitar. The cue screen is the real plan. If this table and the cue screen disagree, trust the cue screen.

| Bars | What happens | Sounds |
|---|---|---|
| 1–12 | Au Claire de la Lune | Analog |
| 13–16 | Chase creeps in | Analog |
| 17–31 | Chase | Analog |
| 32 | Record scratch, everyone stops on beat 3 | Eli |
| 33 | Everyone stops, glass shatter | Daniel |
| 34–35 | Turing interlude: Twinkle remix | **Switch to digital here** |
| 36–51 | Chase again: the harp duel | Digital (Sunni stays folk harp) |
| 52–59 | Digital takes over | Digital |
| 60–67 | Teaching and being taught | Digital |
| 68–71 | Fading back to analog | Liana's real guitar, digital fading under it |
| 72–76 | Au Claire: the finish | Analog (real guitar) |

Your bars and sounds, and the prewritten controls, are in your folder's README. The old plan is in `score/old_song_plan_before_11-30.md`, and the other files in `score/` are old versions too.

## Sensors

- **Flex sensor, light sensor (photoresistor), pressure pad:** wire like a knob, with a 10k resistor. One leg to 3V, other leg to the pin (A2, A3 or A4), and a 10k resistor from that same pin to GND. starter_board reads it as a knob, so name it something like `flex` in `KNOB_NAMES`.
- **Distance sensors and anything else:** depends on the exact part. Ask Eli (sensors and lights).

## Code team

- **Enzo** – board code and wiring
- **Devin** – Processing sound
- **Eli** – sensors and lights
- **Daniel** – performance setup (laptops, cables, sound check)

## Stuck?

- **"The package processing.sound does not exist":** install the Sound library (Set up once, above)
- **"mySounds / drawLook does not exist":** a tab is missing. All 4 .pde files have to be in the same folder
- **Volume or sound jumps around:** an unplugged knob sends random numbers. Leave `VOLUME_KNOB` as "" until it is wired

- **No sound:** check the Sound library is installed and your laptop volume is up
- **"Couldn't open port":** Serial Monitor is still open, close it
- **Wrong port picked:** look at the list in the Processing console, set `PORT_INDEX` to that number
- **Cable:** the HUZZAH32 has a micro-USB port. Newer Macs need a USB-C to micro-USB cable, and it has to be a data cable (charge-only cables won't upload)
- **Upload fails:** try a different USB cable (some are charge only), or hold the board's button while it says Connecting
- **Touch keys too jumpy / not working:** change `SENSITIVITY` in touch_board, or turn on `DEBUG_RAW` to see the numbers
- Still stuck: ask in Discord, someone from the code team will pair with you
