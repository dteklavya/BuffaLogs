# BuffaLogs DevContainer (DC) Development Guide

This guide helps you set up BuffaLogs for development using VSCode DevContainers **without modifying the main repository**.

## 🚀 Quick Start

### Prerequisites
- VSCode with **DevContainers extension**
- Docker
- Git

### Setup Steps

1. **Open in DevContainer (DC)**
   ```bash
   git clone https://github.com/certego/BuffaLogs.git
   cd BuffaLogs
   # Open in VSCode, then press Ctrl+Shift+P and select:
   # "Dev Containers: Reopen in Container"
   ```

2. **Start Development**: Once open, containers listed in DC's `docker-compose.yaml` will be up and ready. Check on host's terminal:
   ```bash
   $ docker ps
   ```
   At this point, Django app is up on `http:/localhost:8000`, you can attach VS code's debugger using "Python: Django Debug Service" configuration. Details follow...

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

### Using VSCode Tasks

Press `Ctrl+Shift+P` → "Tasks: Run Task":

- **Django: Run Server** - Start development server
- **Django: Migrate** - Run migrations
- **Django: Shell** - Open Django shell
- **Celery: Start Worker** - Start Celery worker
- **Python: Run Tests** - Run tests with coverage
- **Django: Collect Static** - Collect static files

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


### VSCode Settings

Edit `.vscode/settings.json` for:
- Python interpreter path
- Linting preferences
- Testing configuration
- Formatting options


## 🐛 Troubleshooting

Check `.devcontainer/clean_up_containers.sh`, it cleans up any conflicts between docker networks created by VS code and those created by repo level docker compose.

### Getting Help

1. Check container logs: `docker logs buffalogs`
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

Enjoy your enhanced BuffaLogs development experience! 🦬