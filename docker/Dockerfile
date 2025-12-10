# Dockerfile for the Moonshot application
# Use ubuntu-24.04 as base image
FROM python:3.11

# Set environment variables
ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

#WORKDIR /moonshot

# Upadate and install system dependencies
#RUN apt update

#RUN apt install -y software-properties-common

#RUN apt install -y libssl-dev \
#                   rustc \
#                   cargo \
#                   postgresql-client

RUN pip install --no-cache-dir --upgrade pip setuptools wheel

# Copy everthing to the image
COPY ./app_run.sh .
COPY ./moonshot/. .

RUN pip install --no-cache-dir -r requirements.txt

# Create env file
RUN cp .env.example .env

# Permission over script file
RUN chmod +x ./app_run.sh

# Expose port 8000 for the web server
EXPOSE 8000

# Start the PHP built-in server
CMD ["./app_run.sh"]