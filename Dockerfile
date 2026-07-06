# Use official Python base image
FROM python:3.11-slim

# Set workdir
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y build-essential libpq-dev && rm -rf /var/lib/apt/lists/*

# Copy project files
COPY . /app

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Collect static files (if needed)
RUN python manage.py collectstatic --noinput

# Expose port (Vercel uses $PORT env)
ENV PORT 8080
EXPOSE 8080

# Command to run Django via gunicorn
CMD gunicorn mydemo.wsgi:application --bind 0.0.0.0:$PORT --workers 2
