# Landscape Photography Practice Coach · ARA 3549

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="logo">

**Plans a gentle practice routine for landscape frames: sessions, frames, review time and a 4-week goal.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Plans a gentle practice routine for landscape frames: sessions, frames, review time and a 4-week goal. The demo is offline and deterministic: same input, same output, every time.

- Short sessions you repeat beat heroic sessions you skip.
- Review is where the eye actually gets trained.
- Count frames made and reviewed, not hours guessed.
- End each session choosing tomorrow's first frame.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:35490> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Practice sessions per week** = `3.0`
- **Minutes per session** = `54.0`
- **Frames per session** = `14.0`
- **Review share (%)** = `25.0`

Outputs:

- **Practice hours per week**: `2.7`
- **Frames per week**: `42.0`
- **Review minutes per week**: `40.5`
- **4-week sessions goal**: `12.0`

```console
$ ./bin/ara3549 demo
Landscape Photography Practice Coach
{"agent": "ara3549", "name": "Landscape Photography Practice Coach", "inputs": [3.0, 54.0, 14.0, 25.0], "result": [2.7, 42.0, 40.5, 12.0]}
$ ./bin/ara3549 calculate 3.0 54.0 14.0 25.0 3
```

![Headline figure by variant](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3549","port":35490}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your numbers never leave this machine.

## Honest limits

Planning aid, not a light meter: exposure math is exact for the model (EV, stops, equivalent pairs), but real scenes, metering and taste decide the frame. Storage and print figures are estimates - verify backups and test prints. Your photos never leave this machine.

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math, variant factor, validation, trilingual page, linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (35xx · Photography, Light & Image).
