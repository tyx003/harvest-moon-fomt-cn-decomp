"""compare_audio.py -- 对比两段音频的节奏与音色特征。

用法:
  python compare_audio.py <reference.wav> <candidate.wav>

输出：
  - 时长、采样率、RMS
  - 逐秒能量包络（看节奏结构是否一致）
  - 过零率（粗略反映音色亮度）
  - 起始点（onset）间隔的中位数 —— 直接对比 BPM

用它来判断"我渲染的版本"和"游戏里的原声"差在哪：
  能量包络对不上 -> 节奏/段落不对
  过零率差很多    -> 音色不对（乐器选错）
"""
import struct
import sys
import wave


def read_wav(path):
    with wave.open(path, 'rb') as handle:
        channels = handle.getnchannels()
        width = handle.getsampwidth()
        rate = handle.getframerate()
        frames = handle.getnframes()
        raw = handle.readframes(frames)
    if width == 2:
        samples = struct.unpack('<%dh' % (len(raw) // 2), raw)
    elif width == 1:
        samples = [b - 128 for b in raw]
    else:
        raise SystemExit('unsupported sample width %d' % width)
    if channels > 1:
        samples = samples[::channels]
    return list(samples), rate


def envelope(samples, rate, window=0.05):
    step = max(1, int(rate * window))
    values = []
    for start in range(0, len(samples) - step, step):
        chunk = samples[start:start + step]
        rms = (sum(x * x for x in chunk) / len(chunk)) ** 0.5
        values.append(rms)
    return values


def zero_crossing_rate(samples):
    if len(samples) < 2:
        return 0.0
    crossings = sum(1 for i in range(1, len(samples)) if (samples[i - 1] < 0) != (samples[i] < 0))
    return crossings / len(samples)


def onsets(env, window=0.05):
    """Return onset times (seconds) where the envelope jumps up."""
    times = []
    for i in range(2, len(env)):
        if env[i] > env[i - 1] * 1.8 and env[i] > max(env[i - 2], 200):
            times.append(i * window)
    return times


def describe(path):
    samples, rate = read_wav(path)
    duration = len(samples) / rate
    rms = (sum(x * x for x in samples) / max(1, len(samples))) ** 0.5
    env = envelope(samples, rate)
    zcr = zero_crossing_rate(samples)
    hits = onsets(env)
    gaps = [round(hits[i + 1] - hits[i], 2) for i in range(len(hits) - 1)]
    print('== %s' % path)
    print('   %.2f s @ %d Hz   rms %.0f   zero-crossing %.3f' % (duration, rate, rms, zcr))
    print('   onsets: %d' % len(hits))
    if gaps:
        gaps_sorted = sorted(gaps)
        print('   onset 间隔中位数 %.2f s（约 %.0f BPM）' % (
            gaps_sorted[len(gaps_sorted) // 2],
            60.0 / max(0.01, gaps_sorted[len(gaps_sorted) // 2])))
    stamp = '   envelope (每 0.5s):'
    line = ''
    for i in range(0, len(env), 10):
        line += '%5.0f' % env[i]
    print(stamp)
    print('  ' + line[:1900])
    return duration, rms, zcr, len(hits)


def main():
    if len(sys.argv) < 3:
        print(__doc__)
        return 1
    for path in sys.argv[1:3]:
        describe(path)
    return 0


if __name__ == '__main__':
    sys.exit(main())
