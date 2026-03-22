import os

import httpx

API_KEY = os.environ["ANTHROPIC_API_KEY"]
API_URL = "https://api.anthropic.com/v1/messages"

HEADERS = {
    "x-api-key": API_KEY,
    "anthropic-version": "2023-06-01",
    "content-type": "application/json",
}


def chat(prompt, system):
    payload = {
        "model": "claude-opus-4-6",
        "max_tokens": 16000,
        "messages": [{"role": "user", "content": prompt}],
    }

    if system:
        payload["system"] = system

    with httpx.Client(timeout=60) as client:
        response = client.post(API_URL, headers=HEADERS, json=payload)
        response.raise_for_status()
        data = response.json()

    for block in data["content"]:
        if block["type"] == "text":
            return block["text"]
    return ""


if __name__ == "__main__":
    answer = chat(prompt="What is the capital of Russia?", system="answer my like mexican, but in english")
    print(answer)

