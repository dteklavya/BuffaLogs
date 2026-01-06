#!/bin/bash

# Development helper script for BuffaLogs
# This script provides convenience commands for development

echo "🦬 BuffaLogs Development Helper"
echo "================================"

# Check if we're in the DevContainer
if [ ! -f "/opt/certego/buffalogs/manage.py" ]; then
    echo "❌ Error: Not in BuffaLogs DevContainer"
    echo "Please run this script inside the DevContainer"
    exit 1
fi

# Function to check service status
check_service() {
    local service=$1
    local container=$2
    echo "🔍 Checking $service..."
    
    if docker ps --format "table {{.Names}}\t{{.Status}}" | grep -q "$container.*Up" 2>/dev/null; then
        echo "✅ $service is running"
        return 0
    else
        echo "❌ $service is not running"
        return 1
    fi
}

# Function to start Django development server
start_dev_server() {
    echo "🚀 Starting Django development server on 0.0.0.0:8000..."
    python manage.py runserver 0.0.0.0:8000
}

# Function to start Celery worker
start_celery() {
    echo "🐰 Starting Celery worker..."
    python manage.py celery worker --loglevel=info
}

# Function to start Celery beat
start_celery_beat() {
    echo "⏰ Starting Celery beat scheduler..."
    python manage.py celery beat --loglevel=info
}

# Function to run migrations
run_migrations() {
    echo "🗃️ Running Django migrations..."
    python manage.py migrate
}

# Function to create superuser
create_superuser() {
    echo "👤 Creating Django superuser..."
    python manage.py createsuperuser
}

# Function to run tests
run_tests() {
    echo "🧪 Running tests..."
    if command -v pytest &> /dev/null; then
        pytest --verbose --cov=impossible_travel --cov-report=html --cov-report=term-missing
    else
        python manage.py test
    fi
}

# Function to collect static files
collect_static() {
    echo "📁 Collecting static files..."
    python manage.py collectstatic --noinput
}

# Function to open Django shell
django_shell() {
    echo "🐍 Opening Django shell..."
    python manage.py shell
}

# Function to check all services
check_all_services() {
    echo "🔍 Checking all services..."
    check_service "PostgreSQL" "buffalogs_postgres" || true
    check_service "RabbitMQ" "buffalogs_rabbitmq" || true
    check_service "Elasticsearch" "elasticsearch" || true
    check_service "BuffaLogs App" "buffalogs" || true
}

# Function to show help
show_help() {
    echo "Usage: dev.sh [command]"
    echo ""
    echo "Commands:"
    echo "  start, runserver     - Start Django development server (with hot reload)"
    echo "  celery               - Start Celery worker"
    echo "  beat                 - Start Celery beat scheduler"
    echo "  migrate              - Run Django migrations"
    echo "  shell                - Open Django shell"
    echo "  superuser            - Create Django superuser"
    echo "  test                 - Run tests with coverage"
    echo "  collectstatic        - Collect static files"
    echo "  check                - Check all service status"
    echo "  setup                - Initial setup (migrate + collectstatic)"
    echo "  help                 - Show this help message"
    echo ""
    echo "Examples:"
    echo "  ./dev.sh start       # Start development server"
    echo "  ./dev.sh setup       # Initial setup"
    echo "  ./dev.sh check       # Check services"
    echo ""
    echo "Port Access (from host machine):"
    echo "  - Django App:        http://localhost:8000"
    echo "  - Django Admin:      http://localhost:8000/admin"
    echo "  - PostgreSQL:        localhost:5433"
    echo "  - RabbitMQ Mgmt:     http://localhost:15672"
    echo "  - Elasticsearch:     http://localhost:9200"
}

# Main command dispatcher
case "${1:-help}" in
    "start"|"runserver"|"run")
        start_dev_server
        ;;
    "celery"|"worker")
        start_celery
        ;;
    "beat"|"scheduler")
        start_celery_beat
        ;;
    "migrate"|"migration")
        run_migrations
        ;;
    "shell"|"manage")
        django_shell
        ;;
    "superuser"|"admin")
        create_superuser
        ;;
    "test"|"tests")
        run_tests
        ;;
    "collectstatic"|"static")
        collect_static
        ;;
    "check"|"status")
        check_all_services
        ;;
    "setup"|"init")
        echo "🔧 Setting up development environment..."
        run_migrations
        collect_static
        echo "✅ Setup complete! You can now start the server with './dev.sh start'"
        ;;
    "help"|*)
        show_help
        ;;
esac