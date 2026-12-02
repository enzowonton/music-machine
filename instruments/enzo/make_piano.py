# Renders 1-bar piano loops (16 sixteenth notes at 125 bpm) for Enzo's analog keys.
import math, random, struct, wave, sys
RATE = 44100
BAR = round(60 / 125 * 4 * RATE)          # 84672 samples, same as sound.pde
STEP = BAR / 16

def piano_note(buf, start, f0, vel, length):
    B = 0.00035                                # string stiffness -> slightly stretched partials
    n_samp = int(length * RATE)
    parts = []
    for n in range(1, 13):
        fn = n * f0 * math.sqrt(1 + B * n * n)
        if fn > 9000: break
        bright = 0.55 + 0.45 * vel             # harder hits = brighter
        amp = (1 / n ** 1.15) * (bright ** (n - 1))
        fast, slow = 7 + 2.2 * n, 1.6 + 0.5 * n   # two-stage piano decay
        for det in (-0.7, 0.0, 0.8):           # three strings, a few cents apart -> warm beating
            parts.append((2 * math.pi * fn * 2 ** (det / 1200) / RATE, amp / 3, fast, slow, random.random() * 6.28))
    for i in range(n_samp):
        t = i / RATE
        v = 0.0
        for w, a, fast, slow, ph in parts:
            v += a * (0.6 * math.exp(-t * fast) + 0.4 * math.exp(-t * slow)) * math.sin(w * i + ph)
        if i < 220:                            # felt hammer thump
            v += (random.random() * 2 - 1) * 0.08 * vel * (1 - i / 220)
        env = min(1, i / 40) * min(1, (n_samp - i) / 600)
        buf[(start + i) % len(buf)] += v * vel * env

def render(midi, path):
    random.seed(midi)
    f0 = 440 * 2 ** ((midi - 69) / 12)
    buf = [0.0] * BAR
    for k in range(16):
        vel = (1.0 if k % 4 == 0 else 0.78) * random.uniform(0.92, 1.0)   # beat accents, a little human
        jitter = int(random.uniform(-60, 60))
        piano_note(buf, int(k * STEP) + jitter, f0, vel, 0.55)
    # small room: two short echoes, wrapped so the loop stays seamless
    out = buf[:]
    for d, g in ((int(0.029 * RATE), 0.22), (int(0.047 * RATE), 0.15)):
        for i in range(BAR):
            out[i] += g * buf[(i - d) % BAR]
    peak = max(abs(x) for x in out)
    with wave.open(path, 'w') as w:
        w.setnchannels(1); w.setsampwidth(2); w.setframerate(RATE)
        w.writeframes(b''.join(struct.pack('<h', int(x * 0.6 / peak * 32767)) for x in out))
    print('wrote', path)

outdir = sys.argv[1]
for name, midi in (('c', 72), ('d', 74), ('eb', 75)):
    render(midi, f'{outdir}/piano_{name}_analog.wav')
