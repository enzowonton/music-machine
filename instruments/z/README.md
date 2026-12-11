# Zitlali's Music Machine

You have 4 buttons. Each one plays one of your sounds:

- Button 1: Loop 1 (analog)
- Button 2: Loop 1 (digital)
- Button 3: Loop 2 (analog)
- Button 4: Loop 2 (digital)

## Step 1: put the code on your board

1. Plug your board into your laptop with the USB cable.
2. Open the `z_board` folder, then open `z_board.ino` in Arduino IDE.
3. Tools > Board > pick "Adafruit ESP32 Feather". Tools > Port > pick the one that shows up when you plug in.
4. Click the Upload arrow (top left). Wait for "Done uploading".

## Step 2: run the sounds

1. Open the `z_sketch` folder, then open `z_sketch.pde` in Processing.
2. First time only: Sketch > Import Library > Manage Libraries, search "Sound", click Install.
3. Click the Play button (top left).
4. Press your buttons. You should hear your sounds.

Keep everything inside `z_sketch` together (the other tabs and the `data` folder), or it won't find your sounds.

## If something's off

- **Nothing plays:** close Arduino's Serial Monitor if it's open, then unplug and replug the board and hit Play again.
- **Want to test without the board?** Click the Processing window and press 1, 2, 3, 4 on your keyboard.
- **A button plays the wrong sound:** message Enzo.

**Note:** your `z_sketch/board.pde` looks for COM7 first (your Windows laptop). If `shared/sync.sh` is ever run again, put that line back.
