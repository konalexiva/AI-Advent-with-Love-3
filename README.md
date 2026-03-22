# AI Advent with Love 3

> Labs 1 and 2.

## Setup

Set your Anthropic API key:

```bash
export ANTHROPIC_API_KEY=your_api_key_here
```

## Usage

```bash
make lab1_run
```

Or directly (requires venv activated with dependencies installed):

```bash
python lab1/script.py
```

## Lab 2 — Prompt restrictions

Sends the same prompt in two modes and compares responses:
- **free** — no restrictions (default `max_tokens=1024`)
- **strict** — plain text only, max 80 words, stop sequences applied

```bash
make lab2_run       # both modes
make lab2_free      # without restrictions
make lab2_strict    # with restrictions
```

Or directly:

```bash
python lab2/script.py --mode both
python lab2/script.py --mode free
python lab2/script.py --mode strict
```
