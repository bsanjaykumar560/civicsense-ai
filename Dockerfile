FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PORT=10000

WORKDIR /app

# Minimal OS libraries required by OpenCV headless, unzip & cloud MySQL TLS
RUN apt-get update && apt-get install -y --no-install-recommends \
        ca-certificates \
        unzip \
        libglib2.0-0 \
        libgomp1 \
    && rm -rf /var/lib/apt/lists/*

# Lightweight production deps (ONNX Runtime — ~180 MB RAM, NO heavy PyTorch!)
COPY requirements-prod.txt .
RUN pip install --upgrade pip \
    && pip install -r requirements-prod.txt

# Extract application code, templates, static assets & ONNX model
COPY deploy.zip /app/deploy.zip
RUN unzip -o /app/deploy.zip -d /app && rm -f /app/deploy.zip

RUN mkdir -p /app/uploads && chmod -R 777 /app/uploads

EXPOSE 10000

CMD ["sh", "-c", "gunicorn -w 1 --threads 4 --timeout 120 -b 0.0.0.0:${PORT:-10000} app:app"]
