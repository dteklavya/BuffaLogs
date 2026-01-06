# BuffaLogs DevContainer Development Guide

This guide helps you set up BuffaLogs for development using VSCode DevContainers **without modifying the main repository structure**.

## 🚀 Quick Start

### Prerequisites
- VSCode with **DevContainers extension**
- Docker Desktop
- Git

### Setup Steps

1. **Open in DevContainer**
   ```bash
   git clone https://github.com/certego/BuffaLogs.git
   cd BuffaLogs
   # Open in VSCode, then press F1 and select:
   # "Dev Containers: Reopen in Container"
   ```

2. **Configure Environment**
   ```bash
   # Create environment file from example
   cp .devcontainer/buffalogs.env.example ../config/buffalogs/buffalogs.env
   ```

3. **Initial Setup**
   ```bash
   ./.devcontainer/dev.sh setup
   ```

4. **Start Development**
   ```bash
   ./.devcontainer/dev.sh start
   ```

## 🛠️ Development Workflow

### Using the Development Script

The `.devcontainer/dev.sh` script provides convenient commands:

```bash
# Start Django development server (hot reload)
./.devcontainer/dev.sh start

# Start Celery worker (background tasks)
./.devcontainer/dev.sh celery

# Start Celery beat (scheduler)
./.devcontainer/dev.sh beat

# Run database migrations
./.devcontainer/dev.sh migrate

# Open Django shell
./.devcontainer/dev.sh shell

# Create superuser
./.devcontainer/dev.sh superuser

# Run tests
./.devcontainer/dev.sh test

# Check all services
./.devcontainer/dev.sh check

# Initial setup (migrate + collectstatic)
./.devcontainer/dev.sh setup
```

### Using VSCode Tasks

Press `Ctrl+Shift+P` → "Tasks: Run Task":

- **Django: Run Server** - Start development server
- **Django: Migrate** - Run migrations
- **Django: Shell** - Open Django shell
- **Celery: Start Worker** - Start Celery worker
- **Python: Run Tests** - Run tests with coverage
- **Django: Collect Static** - Collect static files

### Using VSCode Debugger

1. Set breakpoints in your code
2. Press `F5` or go to Run and Debug panel
3. Select **"Python: Django"**
4. Debugger attaches and starts server

Available debug configurations:
- **Python: Django** - Main development server
- **Python: Django Test** - Test debugging
- **Python: Celery Worker** - Celery debugging
- **Python: Migrate** - Migration debugging
- **Python: Django Shell** - Shell debugging

## 🐳 DevContainer Architecture

### How It Works

The DevContainer setup **extends the original docker-compose.yaml** without modifying it:

- **Original Services**: Uses existing `buffalogs_postgres`, `buffalogs_rabbitmq`
- **Development Extensions**: Adds development overrides in `.devcontainer/docker-compose.yaml`
- **Volume Mounts**: Maps your local code into container for hot reload
- **Development Tools**: Adds debugging tools, linters, formatters

### Service Architecture

| Service | Purpose | Access |
|---------|---------|--------|
| **buffalogs** | Django app (dev mode) | http://localhost:8000 |
| **buffalogs_postgres** | Database | localhost:5433 |
| **buffalogs_rabbitmq** | Message queue | http://localhost:15672 |
| **elasticsearch** | Search engine (dev) | http://localhost:9200 |
| **buffalogs_celery** | Background tasks | Container only |

## 📊 Service Access

From your host machine, you can access:

| Service | URL | Description |
|---------|-----|-------------|
| Django App | http://localhost:8000 | Main application |
| Django Admin | http://localhost:8000/admin | Admin interface |
| PostgreSQL | localhost:5433 | Database (user: default_user, pass: password) |
| RabbitMQ Management | http://localhost:15672 | Message queue UI (guest/guest) |
| Elasticsearch | http://localhost:9200 | Search engine |

## 🔄 Hot Reload & Auto-Restart

The DevContainer provides **automatic hot reload**:

- **Python Files**: Django development server auto-restarts on changes
- **Templates**: Auto-reloads without server restart
- **Static Files**: Auto-collected on changes
- **Volume Mount**: `../buffalogs:/opt/certego/buffalogs` syncs your code

## 🧪 Testing & Code Quality

### Running Tests
```bash
# Using dev script
./.devcontainer/dev.sh test

# Using pytest directly
pytest --verbose --cov=impossible_travel --cov-report=html

# Using VSCode tasks
Ctrl+Shift+P → "Tasks: Run Task" → "Python: Run Tests"
```

### Code Formatting
```bash
# Format all Python files
black .

# Check formatting
black --check .
```

### Linting
```bash
# Lint all files
pylint impossible_travel/

# Lint specific file
pylint impossible_travel/models.py
```

## ⚙️ Configuration

### Environment Variables

Copy the example configuration:
```bash
cp .devcontainer/buffalogs.env.example ../config/buffalogs/buffalogs.env
```

Key settings in `config/buffalogs/buffalogs.env`:
```bash
# Django settings
SECRET_KEY=your-secret-key
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1,0.0.0.0,buffalogs

# BuffaLogs detection parameters
CERTEGO_BUFFALOGS_DISTANCE_KM_ACCEPTED=500
CERTEGO_BUFFALOGS_VEL_TRAVEL_ACCEPTED=900
CERTEGO_BUFFALOGS_USER_LEARNING_PERIOD=30
```

### VSCode Settings

Edit `.vscode/settings.json` for:
- Python interpreter path
- Linting preferences
- Testing configuration
- Formatting options

## 🚀 Development Tips

### Productivity Tips

1. **Multiple Terminals**: Split VSCode terminal to run:
   - Terminal 1: `./.devcontainer/dev.sh start` (Django server)
   - Terminal 2: `./.devcontainer/dev.sh celery` (Celery worker)

2. **Debugging**: Set breakpoints and press F5 to debug with live data

3. **Database Access**: Use DBeaver or similar to connect to `localhost:5433`

4. **Test Data**: Use Django shell to create test data:
   ```bash
   ./.devcontainer/dev.sh shell
   ```

### Common Development Commands

```bash
# Create superuser for admin access
./.devcontainer/dev.sh superuser

# Apply new migrations after model changes
./.devcontainer/dev.sh migrate

# Run specific tests
pytest impossible_travel/tests/test_detection.py -v

# Check service status
./.devcontainer/dev.sh check
```

## 🐛 Troubleshooting

### Common Issues

1. **Container won't start**
   - Ensure Docker Desktop is running
   - Check for port conflicts (8000, 5433, 5672, 15672, 9200)

2. **Database connection errors**
   - Wait for PostgreSQL to be healthy: `./.devcontainer/dev.sh check`
   - Run migrations: `./.devcontainer/dev.sh migrate`

3. **Hot reload not working**
   - Verify volume mount is working
   - Check you're editing files in `buffalogs/` not `.devcontainer/`

4. **Celery not processing tasks**
   - Start Celery worker: `./.devcontainer/dev.sh celery`
   - Check RabbitMQ connection

5. **Debugger not attaching**
   - Use `--noreload` flag when debugging
   - Set breakpoints before starting debugger

### Getting Help

1. Check container logs: `docker logs buffalogs`
2. Verify service health: `./.devcontainer/dev.sh check`
3. Check VSCode DevContainer logs
4. Ensure environment file exists and is configured

## 🆚 DevContainer vs Traditional Development

### DevContainer Benefits ✅
- **Zero setup**: No local Python, PostgreSQL, RabbitMQ installation
- **Consistency**: Same environment for all developers
- **Integration**: Full VSCode debugging, linting, formatting
- **Isolation**: No conflicts with local projects
- **Portability**: Works on any machine with Docker

### Traditional Development Issues ❌
- Manual service installation and configuration
- Version conflicts between projects
- Different environments per developer
- Manual debugger setup
- Local dependency management

## 📚 Additional Resources

- [VSCode DevContainers Documentation](https://code.visualstudio.com/docs/devcontainers/containers)
- [Django Documentation](https://docs.djangoproject.com/)
- [BuffaLogs Repository](https://github.com/certego/BuffaLogs)
- [Docker Documentation](https://docs.docker.com/)

## 🎯 Quick Reference

```bash
# Essential commands
./.devcontainer/dev.sh setup      # Initial setup
./.devcontainer/dev.sh start      # Start development server
./.devcontainer/dev.sh celery     # Start Celery worker
./.devcontainer/dev.sh test       # Run tests
./.devcontainer/dev.sh check      # Check services

# VSCode shortcuts
F5                                # Start debugging
Ctrl+Shift+P → "Tasks: Run Task"  # Run predefined tasks
Ctrl+`                            # Open terminal
```

Enjoy your enhanced BuffaLogs development experience! 🦬