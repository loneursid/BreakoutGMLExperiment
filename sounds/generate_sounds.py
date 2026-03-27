# sounds/generate_sounds.py
# Run with: python generate_sounds.py
# Requires: Python 3.8+, no external dependencies (uses stdlib wave + struct only)

import wave, struct, math, os

SAMPLE_RATE = 44100

def generate_sine(freq_start, freq_end, duration_ms, decay=False):
    samples = []
    n = int(SAMPLE_RATE * duration_ms / 1000)
    for i in range(n):
        t = i / SAMPLE_RATE
        freq = freq_start + (freq_end - freq_start) * (i / n)
        amplitude = 0.5
        if decay:
            amplitude *= max(0, 1 - (i / n))
        sample = amplitude * math.sin(2 * math.pi * freq * t)
        samples.append(int(sample * 32767))
    return samples

sounds = {
    "snd_paddle_hit": generate_sine(180, 180, 80),
    "snd_wall_hit":   generate_sine(440, 440, 60),
    "snd_brick_hit":  generate_sine(600, 600, 50, decay=True),
    "snd_ball_lost":  generate_sine(90,  90,  120),
    "snd_win":        generate_sine(523, 1047, 400),
}

for name, samples in sounds.items():
    path = os.path.join(os.path.dirname(__file__), f"{name}.wav")
    with wave.open(path, "w") as f:
        f.setnchannels(1)
        f.setsampwidth(2)
        f.setframerate(SAMPLE_RATE)
        f.writeframes(struct.pack(f"<{len(samples)}h", *samples))
    print(f"Generated {path}")
