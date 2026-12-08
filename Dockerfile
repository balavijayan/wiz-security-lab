# INTENTIONAL LAB IMAGE: Python 3.8 is end-of-life.
FROM python:3.8-slim

WORKDIR /app

# INTENTIONAL: old dependencies and unnecessary build tooling.
RUN apt-get update && apt-get install -y --no-install-recommends gcc \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

# INTENTIONAL: process runs as root (no USER directive).
EXPOSE 5000
CMD ["python", "app.py"]
