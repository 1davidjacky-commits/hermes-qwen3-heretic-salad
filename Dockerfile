FROM ghcr.io/ggml-org/llama.cpp:server-cuda

ARG MODEL_URL
ARG MODEL_FILE=model.gguf

USER root

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends ca-certificates curl; \
    rm -rf /var/lib/apt/lists/*; \
    mkdir -p /models; \
    curl -L --fail --retry 8 --retry-delay 10 --connect-timeout 60 \
      -o "/models/${MODEL_FILE}" "${MODEL_URL}"; \
    chmod 0444 "/models/${MODEL_FILE}"

ENV MODEL_PATH=/models/model.gguf

EXPOSE 8080

ENTRYPOINT ["/app/llama-server"]
CMD ["--model", "/models/model.gguf", "--host", "0.0.0.0", "--port", "8080", "--ctx-size", "65536", "--n-gpu-layers", "99", "--parallel", "1", "--cache-ram", "0", "--cache-type-k", "q4_0", "--cache-type-v", "q4_0", "--jinja", "--flash-attn", "--batch-size", "1024", "--ubatch-size", "512"]
