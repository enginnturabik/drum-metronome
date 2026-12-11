# Drum Metronome

A metronome built for drummers. It is a single HTML file with no dependencies, and it works offline on any desktop browser.

**▶ Try it in your browser: https://enginnturabik.github.io/drum-metronome/**

![Drum Metronome screenshot](docs/screenshot.png)

## Features

- **Tight timing.** Clicks are scheduled ahead on the Web Audio clock, and a Web Worker drives the scheduler so it keeps time even when the window is in the background.
- **Tempo control.** 20–320 BPM with ±1/±5 buttons (hold to repeat), a slider, the mouse wheel, typing a number, or tap tempo.
- **Accent patterns.** Click any beat to make it an accent, a normal click or silent. Accenting 2 and 4 gives you a backbeat click.
- **Time signatures.** One-click 2/4, 3/4, 4/4, 5/4, 6/8, 7/8 (2+2+3), 9/8 and 12/8, or set 1–16 beats per bar.
- **Subdivisions.** 8ths, triplets, 16ths, 5- and 6-tuplets and 32nds, with a swing/shuffle control.
- **Six synthesized sounds.** Classic click, woodblock, cowbell, hi-hat, rim click and beep, with separate levels for accents, beats and subdivisions.
- **Screen flash.** The window can flash on every beat or on the downbeat, for when the kit drowns out the click.
- **Trainer tools:**
  - count-in of 1 or 2 bars
  - gap click (play N bars, then N silent bars) to test your internal time
  - random silence on a share of beats
  - speed trainer (for example +5 BPM every 4 bars up to a target tempo)
- **Polyrhythm layer.** A second voice for 3:2, 4:3, 3:4, 5:4, 7:4 or any custom ratio, with its own lights.
- **Presets and practice timer.** Save setups by name and track how long you have practised today. Settings are remembered in the browser.

## Run it

Download or clone the repository, then do one of these:

- On Windows, double-click **`Open Metronome.bat`**. It opens the metronome in its own Microsoft Edge app window, with no tabs or address bar.
- On any system, open **`metronome.html`** in Chrome, Edge, Firefox or Safari.

Keep `Open Metronome.bat` in the same folder as `metronome.html`.

## Keyboard shortcuts

| Key | Action |
| --- | --- |
| `Space` | Start / stop |
| `↑` / `↓` | Tempo ±1 BPM |
| `Shift` + `↑` / `↓` | Tempo ±5 BPM |
| `T` | Tap tempo |
| `[` / `]` | Fewer / more beats per bar |

## How it works

All sounds are synthesized with the Web Audio API (oscillators, filtered noise and gain envelopes), so there are no audio files. The scheduler looks about 120 ms ahead and places every click at an exact time on the audio clock. The beat lights read the same clock, corrected for output latency, so what you see lines up with what you hear.
