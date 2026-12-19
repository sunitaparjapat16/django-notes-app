
# =====================================================
# Dockerfile for Django Notes Application
# Testing GitHub Webhook - checking automatic Jenkins pipeline trigger
# =====================================================

# Use official Python 3.9 base image
FROM python:3.9

# Set the working directory inside the Docker container
WORKDIR /app/backend

# Copy requirements file into the container
COPY requirements.txt /app/backend

# Update package lists and install required system dependencies
# gcc is required to compile Python packages
# default-libmysqlclient-dev and pkg-config are required for MySQL connectivity
RUN apt-get update \
    && apt-get upgrade -y \
    && apt-get install -y gcc default-libmysqlclient-dev pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Install MySQL database connector for Python
RUN pip install mysqlclient

# Install all Python dependencies listed in requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the complete Django application into the container
COPY . /app/backend

# Expose port 8000 for accessing the Django application
EXPOSE 8000

# Start the Django development server
# Bind to 0.0.0.0 so the application is accessible outside the container
CMD ["python3", "manage.py", "runserver", "0.0.0.0:8000"]

# Database migration commands (currently disabled)
# RUN python manage.py migrate
# RUN python manage.py makemigrations

# End of Dockerfile
