# Base image
FROM python:3.9-slim

# Set environment variables
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    VIRTUAL_ENV=/venv

# Install system dependencies
RUN apt-get update && apt-get install -y \
    build-essential \
    curl \
    libffi-dev \
    libjpeg-dev \
    libpq-dev \
    libwebp-dev \
    postgresql-client \
    python3-dev \
    redis \
    zlib1g-dev \
    && rm -rf /var/lib/apt/lists/*

# Create working directory
WORKDIR /app

# Install virtualenv
RUN python -m venv $VIRTUAL_ENV
ENV PATH="$VIRTUAL_ENV/bin:$PATH"

# Copy requirements
COPY requirements*.txt ./

# Install Python dependencies
RUN pip install --upgrade pip && \
    pip install -r requirements.txt && \
    pip install -r requirements-dev.txt && \
    pip install -r requirements-doc.txt && \
    pip install -r requirements-setup.txt && \
    pip install -r requirements-test.txt

# Expose port
EXPOSE 8000

# Default command
CMD ["envdir", "envs/dev", "python", "manage.py", "runserver", "0.0.0.0:8000"]
