# Base image
FROM python:3.11-slim

# Working directory inside container
WORKDIR /app

# Copy requirements and install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy source code
COPY . .

# Set port and start app with Gunicorn
ENV PORT=8080
CMD exec gunicorn --bind :$PORT app:app
