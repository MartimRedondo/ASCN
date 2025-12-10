#!/bin/bash

set -e  # Exit on errors
echo "Starting app_run.sh script..."

#echo "Activating virtual environment..."
#source /python3/bin/activate

echo "Running database migrations..."
python manage.py migrate || echo "Migration failed!"

echo "Seeding skip..."
#python seed.py

echo "Starting server..."
python -u manage.py runserver 0.0.0.0:8000 || echo "Server failed to start!"