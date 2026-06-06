# Hermes Qwen3 Heretic Salad Image

Remote-built llama.cpp image for Salad. The model is downloaded during GitHub Actions,
so the large GGUF is not stored on the local Mac.

Default model:

`Qwen3-Coder-30B-A3B-Instruct-Heretic.i1-IQ2_XS.gguf`

Default runtime:

`llama-server` on port `8080`, OpenAI-compatible `/v1` API, 64k context, q4 KV cache.
