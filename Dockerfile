# ============================================================
# Dockerfile — Production container for Image Generative AI
# ============================================================

# Use official PyTorch image with CUDA 11.8 support
FROM pytorch/pytorch:2.0.1-cuda11.7-cudnn8-runtime

# Set working directory inside container
WORKDIR /app

# ── System Dependencies ──────────────────────────────────────
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
    git \
    curl \
    libgl1-mesa-glx \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# ── Python Dependencies ──────────────────────────────────────
# Copy requirements first (layer caching optimization)
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# ── Application Code ─────────────────────────────────────────
COPY backend/ ./backend/
COPY frontend/ ./frontend/
COPY .env.example .env

# ── Create output directory ───────────────────────────────────
RUN mkdir -p outputs

# ── Expose Port ──────────────────────────────────────────────
EXPOSE 8000

# ── Health Check ─────────────────────────────────────────────
HEALTHCHECK --interval=30s --timeout=30s --start-period=120s --retries=3 \
  CMD curl -f http://localhost:8000/api/health || exit 1

# ── Start Command ─────────────────────────────────────────────
CMD ["uvicorn", "backend.main:app", "--host", "0.0.0.0", "--port", "8000", "--workers", "1"]
