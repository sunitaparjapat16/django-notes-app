
# GitHub Webhook Test - Commit 001
# Change this comment and push to GitHub to test automatic Jenkins triggering.

FROM python:3.9

# Set application working directory
WORKDIR /app/backend

# Copy Python dependencies file
COPY requirements.txt /app/backend

# Install required system packages
RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y gcc default-libmysqlclient-dev pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Install MySQL connector
RUN pip install mysqlclient

# Install Python application dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application source code
COPY . /app/backend

# Expose Django application port
EXPOSE 8000

# Start Django application
CMD ["python3", "manage.py", "runserver", "0.0.0.0:8000"]

# Database migration commands (currently disabled)
# RUN python manage.py migrate
# RUN python manage.py makemigrations

# End of Dockerfile
