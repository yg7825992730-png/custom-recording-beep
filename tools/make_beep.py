#!/usr/bin/env python3
"""生成一段提示音 wav：python3 make_beep.py --freq 880 --seconds 0.4 --out beep.wav"""
import argparse, math, struct, wave

p = argparse.ArgumentParser()
p.add_argument("--freq", type=float, default=880)
p.add_argument("--seconds", type=float, default=0.4)
p.add_argument("--out", default="beep.wav")
a = p.parse_args()

rate = 44100
frames = int(rate * a.seconds)
with wave.open(a.out, "wb") as w:
    w.setnchannels(1); w.setsampwidth(2); w.setframerate(rate)
    for i in range(frames):
        fade = min(1.0, i / 500, (frames - i) / 500)  # 首尾淡入淡出，不刺耳
        sample = int(12000 * fade * math.sin(2 * math.pi * a.freq * i / rate))
        w.writeframes(struct.pack("<h", sample))
print("已生成", a.out)
