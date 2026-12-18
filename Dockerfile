FROM python:3.11-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    for i in 1 2 3; do apt-get update && break || sleep 5; done; \
    apt-get install -y --no-install-recommends stockfish ca-certificates; \
    mkdir -p /app/engines; \
    SF_PATH="$(command -v stockfish || true)"; \
    if [ -z "$SF_PATH" ] && [ -x /usr/games/stockfish ]; then SF_PATH="/usr/games/stockfish"; fi; \
    ln -sf "$SF_PATH" /app/engines/stockfish; \
    rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . /app

RUN pip install --no-cache-dir -r requirements.txt

CMD ["python", "lichess-bot.py"]
