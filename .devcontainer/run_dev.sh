#!/bin/bash

# Change the working directory
cd /opt/certego/buffalogs/

# Check if we're in development mode
if [ "$DEBUG" = "1" ] || [ "$CERTEGO_BUFFALOGS_DEBUG" = "True" ]; then
    echo "Starting Django development server..."
    # Apply migrations
    python manage.py migrate
    
    # Check if debugpy should be used (when VS Code debugger is attached)
    if [ "$USE_DEBUGPY" = "1" ]; then
        echo "Starting with debugpy debugger..."
        python -m debugpy --listen 0.0.0.0:5678 manage.py runserver 0.0.0.0:8000
    else
        echo "Starting regular Django development server..."
        python manage.py runserver 0.0.0.0:8000
    fi
else
    echo "Starting production server with uwsgi..."
    # Apply migration before starting uwsgi
    python manage.py migrate

    # Manage static files
    python manage.py collectstatic --noinput --clear

    # Run server
    uwsgi --ini buffalogs_uwsgi.ini
fi