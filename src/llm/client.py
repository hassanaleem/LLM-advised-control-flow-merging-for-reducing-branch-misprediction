"""HTTP client for the GPT oss-120b inference endpoint."""

from __future__ import annotations

import os

import requests

LLM_API_BASE_URL = os.getenv("LLM_API_BASE_URL", "https://llm-api.arc.vt.edu/api/v1/")
LLM_MODEL = "gpt-oss-120b"

_TIMEOUT_SECONDS = 180


def _get_api_key() -> str:
    api_key = os.getenv("LLM_API_KEY")
    if not api_key:
        raise RuntimeError("Missing LLM_API_KEY; export it in your shell before running the LLM stage.")
    return api_key


def chat_completion(messages: list[dict], *, temperature: float = 0.1) -> str:
    """Send a chat completion request and return the assistant message content."""
    response = requests.post(
        f"{LLM_API_BASE_URL.rstrip('/')}/chat/completions",
        headers={
            "Content-Type": "application/json",
            "Authorization": f"Bearer {_get_api_key()}",
        },
        json={
            "model": LLM_MODEL,
            "messages": messages,
            "temperature": temperature,
        },
        timeout=_TIMEOUT_SECONDS,
    )
    response.raise_for_status()
    return response.json()["choices"][0]["message"]["content"]
