# Fotografía de paisaje · Guía de práctica · ARA 3549

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="logo">

**Planifica una rutina leve de práctica de fotogramas de paisaje: sesiones, fotogramas, repaso y meta de 4 semanas.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Planifica una rutina leve de práctica de fotogramas de paisaje: sesiones, fotogramas, repaso y meta de 4 semanas. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Las sesiones cortas repetidas vencen a las heroicas que se saltan.
- En el repaso se entrena de verdad el ojo.
- Cuenta fotogramas hechos y repasados, no horas estimadas.
- Termina cada sesión eligiendo el primer fotograma de mañana.

![Captura de la interfaz](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:35490> — EN by default, PT/ES in the selector (preference saved).

## Ejemplo real (demo determinista)

Entradas (see `exemplo/entrada.json`):

- **Sesiones de práctica por semana** = `3.0`
- **Minutos por sesión** = `54.0`
- **Fotogramas por sesión** = `14.0`
- **Parte de repaso (%)** = `25.0`

Salidas:

- **Horas de práctica por semana**: `2.7`
- **Fotogramas por semana**: `42.0`
- **Minutos de repaso por semana**: `40.5`
- **Meta de sesiones en 4 semanas**: `12.0`

```console
$ ./bin/ara3549 demo
Landscape Photography Practice Coach
{"agent": "ara3549", "name": "Landscape Photography Practice Coach", "inputs": [3.0, 54.0, 14.0, 25.0], "result": [2.7, 42.0, 40.5, 12.0]}
$ ./bin/ara3549 calculate 3.0 54.0 14.0 25.0 3
```

![Cifra principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3549","port":35490}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib solo en `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y las specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus números nunca salen de esta máquina.

## Límites honestos

Ayuda de planificación, no fotómetro: la matemática de exposición es exacta para el modelo (EV, pasos, pares equivalentes), pero la escena real, la medición y el gusto deciden el fotograma. Almacenamiento e impresión son estimaciones: verifica copias e impresiones de prueba. Tus fotos nunca salen de esta máquina.

## Pruebas

`make check` corre `crystal tool format --check`, `crystal spec` (matemática del núcleo, variante, validación, página trilingüe, READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Part of the ARA family (35xx · Photography, Light & Image).
