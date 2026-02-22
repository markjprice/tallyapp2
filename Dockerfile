# Use an official Python image as the base
FROM python:3.12-slim

# Prevents Python from writing .pyc files and 
# buffers to stdout/stderr
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set a working directory inside the container
WORKDIR /app

# System deps (optional but common): build tools 
# for some Python packages
RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install Python dependencies first
# (for better layer caching)
COPY requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt

# Copy the rest of the project
COPY . /app/

# Default command for the container (development-friendly)
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
