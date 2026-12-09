# Use a lightweight official Python base image
FROM python:3.11-slim

# Prevent Python from writing .pyc files and buffer stdout/stderr
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Set working directory inside the container
WORKDIR /app

# Install dependencies first so Docker caches this layer
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# Copy project source and tests
COPY calculator.py test_calculator.py ./

# Run pytest with coverage gate by default
CMD ["pytest", "--cov=calculator", "--cov-report=term-missing", "--cov-fail-under=80"]