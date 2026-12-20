
FROM python:3.12-slim

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

COPY requirements-docker.txt .

# Install CPU-only PyTorch
RUN pip install --no-cache-dir \
    --index-url https://download.pytorch.org/whl/cpu \
    torch

# Install remaining Python dependencies
RUN pip install --no-cache-dir -r requirements-docker.txt

COPY . .

RUN mkdir -p artifacts

CMD ["python", "-m", "src.inference_pipeline"]
