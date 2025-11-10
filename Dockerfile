FROM python:3.11-slim

# Install system deps
RUN apt-get update \
    && apt-get install -y --no-install-recommends build-essential gcc \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy requirements and install
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Copy app source
COPY . /app

# Ensure PYTHONPATH includes project root
ENV PYTHONPATH=/app

# Expose the default port (Render sets $PORT at runtime)
EXPOSE 10000

# Use gunicorn to serve the Flask app (main:app must define Flask `app`)
# At runtime Render will provide $PORT environment variable; use it when starting
CMD ["/bin/sh", "-lc", "exec gunicorn main:app --bind 0.0.0.0:${PORT:-10000} --workers 4 --threads 2"]
