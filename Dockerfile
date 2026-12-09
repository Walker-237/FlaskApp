# Lightweight Python base image
FROM python:3.13-slim

# Working directory inside the container
WORKDIR /app

# 1. Install the Flask dependencies (copied first to benefit from layer caching)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 2. Copy the application code into the container
COPY . .

# 3. Port on which the Flask application listens
EXPOSE 5000

# 4. Run the Flask application
CMD ["python", "app.py"]
