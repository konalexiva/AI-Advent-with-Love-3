import os

import httpx

API_KEY = os.environ["ANTHROPIC_API_KEY"]
API_URL = "https://api.anthropic.com/v1/messages"

HEADERS = {
    "x-api-key": API_KEY,
    "anthropic-version": "2023-06-01",
    "content-type": "application/json",
}

PROMPT = "Explain what is machine learning."


def chat(prompt, system=None, max_tokens=1024, stop_sequences=None):
    payload = {
        "model": "claude-opus-4-6",
        "max_tokens": max_tokens,
        "messages": [{"role": "user", "content": prompt}],
    }
    if system:
        payload["system"] = system
    if stop_sequences:
        payload["stop_sequences"] = stop_sequences

    with httpx.Client(timeout=60) as client:
        response = client.post(API_URL, headers=HEADERS, json=payload)
        response.raise_for_status()
        data = response.json()

    text = ""
    for block in data["content"]:
        if block["type"] == "text":
            text = block["text"]
            break

    stop_reason = data.get("stop_reason", "unknown")
    input_tokens = data["usage"]["input_tokens"]
    output_tokens = data["usage"]["output_tokens"]
    return text, stop_reason, input_tokens, output_tokens


def print_result(label, text, stop_reason, input_tokens, output_tokens):
    separator = "-" * 60
    print(f"\n{'=' * 60}")
    print(f"  {label}")
    print(f"{'=' * 60}")
    print(f"Stop reason : {stop_reason}")
    print(f"Tokens      : {input_tokens} in / {output_tokens} out")
    print(separator)
    print(text)
    print(separator)


if __name__ == "__main__":
    import argparse

    parser = argparse.ArgumentParser(description="Lab2: prompt restrictions demo")
    parser.add_argument(
        "--mode",
        choices=["free", "strict", "both"],
        default="both",
        help="Run without restrictions (free), with restrictions (strict), or both (default)",
    )
    args = parser.parse_args()

    restricted_system = (
        "Answer in plain text only — no markdown, no bullet points, no headers. "
        "Keep your answer under 80 words."
    )

    if args.mode in ("free", "both"):
        text, stop_reason, inp, out = chat(prompt=PROMPT, max_tokens=1024)
        print_result("WITHOUT restrictions", text, stop_reason, inp, out)

    if args.mode in ("strict", "both"):
        text, stop_reason, inp, out = chat(
            prompt=PROMPT,
            system=restricted_system,
            max_tokens=120,
            stop_sequences=["In summary", "In conclusion", "To summarize"],
        )
        print_result("WITH restrictions", text, stop_reason, inp, out)
