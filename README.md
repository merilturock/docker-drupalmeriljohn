# Dockerized Drupal Infrastructure

A beginner-friendly, containerized Drupal deployment using **Docker Compose, Nginx, PHP-FPM and MariaDB**.

This project provides a ready-to-run Drupal environment with predefined container security controls, resource limits, health checks and isolated Docker networks.

The goal is simple: install Docker, download this repository, follow the instructions and launch Drupal without manually installing PHP, MariaDB or Nginx on your computer.

## Features

- Drupal 11
- PHP 8.3 with PHP-FPM
- Nginx web server
- MariaDB 11.4 database
- Docker Compose orchestration
- Separate frontend and backend networks
- Persistent database storage using Docker volumes
- PHP-FPM and MariaDB health checks
- Service startup dependency management
- Container memory, CPU and PID limits
- `no-new-privileges` security option
- Non-privileged containers
- Nginx protection for Drupal settings and uploaded PHP files
- Environment-based database configuration
- Git exclusions for secrets, generated dependencies and database data

## 1. Requirements

You need:

- A computer running Windows, macOS or Linux.
- An internet connection.
- Docker Desktop or Docker Engine with Docker Compose.
- Git to clone the repository.

No local PHP, Composer, MariaDB or Nginx installation is required.

**Recommended:** Use a computer with at least 4 GB of available RAM for a comfortable demonstration environment.

## 2. Install Docker

Choose the instructions for your operating system.

### Windows

1. Visit the official [Docker Desktop download page](https://docs.docker.com/desktop/setup/install/windows-install/).
2. Download Docker Desktop for Windows.
3. Run the installer and follow the installation instructions.
4. If prompted, enable the WSL 2 backend.
5. Restart your computer if requested.
6. Open Docker Desktop and wait until Docker has started.

### macOS

1. Visit the official [Docker Desktop for Mac guide](https://docs.docker.com/desktop/setup/install/mac-install/).
2. Download the version matching your Mac:
   - Apple Silicon
   - Intel
3. Open the downloaded installer.
4. Drag Docker into Applications.
5. Open Docker Desktop and complete the initial setup.

### Linux

For Linux users, install Docker Engine and the Docker Compose plugin.

Follow the official installation guide for your distribution:

[Install Docker Engine on Linux](https://docs.docker.com/engine/install/)

[Install Docker Compose](https://docs.docker.com/compose/install/)

Use the official instructions for your distribution rather than installing an unofficial Docker package.

## 3. Verify Docker installation

After Docker has started, open a terminal.

- Windows: Open PowerShell.
- macOS: Open Terminal.
- Linux: Open Terminal.

Run:

```bash
docker --version
docker compose version
docker run hello-world
```

If the test container displays a successful message, Docker is working.

## 4. Install Git

If Git is not already installed:

- Windows: Download it from https://git-scm.com/download/win
- macOS: Download it from https://git-scm.com/download/mac
- Linux: Install Git using your distribution's package manager.

Verify:

```bash
git --version
```

## 5. Download the project

Open your terminal or PowerShell.

Navigate to the directory where you want to store the project.

Clone the repository:

```bash
git clone https://github.com/merilturock/docker-drupalmeriljohn.git
```

Enter the project directory:

```bash
cd docker-drupalmeriljohn
```

You now have the project files on your computer.

Alternatively, you can download the repository as a ZIP file from GitHub and extract it.

## 6. Configure your environment

The project includes an example environment configuration.

Create your local environment file.

**Windows PowerShell:**

```powershell
Copy-Item .env.example .env
```

**macOS / Linux:**

```bash
cp .env.example .env
```

Open `.env` using a text editor.

Update the database passwords:

```env
DRUPAL_ENV=development

DB_NAME=drupal
DB_USER=drupaluser
DB_PASSWORD=CHANGE_THIS_TO_A_STRONG_PASSWORD
DB_ROOT_PASSWORD=CHANGE_THIS_TO_ANOTHER_STRONG_PASSWORD
```

Replace both placeholder passwords with strong, unique passwords.

Save the file.

**Important:**
- Do not share your `.env` file.
- Do not upload it to GitHub.
- Never reuse the example passwords.
- The `.env` file is excluded by `.gitignore`.

## 7. Build the Docker images

From inside the project directory, run:

```bash
docker compose build
```

Docker will build the custom PHP-FPM and Nginx images.

The first build may take several minutes because Docker needs to download the required base images and packages.

## 8. Install Drupal dependencies

Drupal uses Composer to install its required packages.

Run:

```bash
docker compose run --rm --no-deps php composer install
```

This installs Drupal's dependencies inside the project directory.

You do not need to install Composer or PHP on your computer.

## 9. Start Drupal

Run:

```bash
docker compose up -d
```

Docker Compose will start:

1. MariaDB database.
2. PHP-FPM application service.
3. Nginx web server.

The services use health checks and startup dependencies to coordinate their initialization.

## 10. Open Drupal

Open your browser and visit:

**http://localhost:8080**

You should see the Drupal installation page.

Follow the Drupal installation wizard.

When asked for database details, use:

| Setting | Value |
|---|---|
| Database type | MySQL / MariaDB |
| Database name | Value of `DB_NAME` in `.env` |
| Database username | Value of `DB_USER` in `.env` |
| Database password | Value of `DB_PASSWORD` in `.env` |
| Database host | `mariadb` |
| Database port | `3306` |

Choose your Drupal administrator username and password during installation.

Once the installation finishes, your Drupal website is ready.

## 11. Check container status

To see whether your services are running:

```bash
docker compose ps
```

MariaDB and PHP-FPM should report healthy status after their health checks succeed.

Nginx does not have a separate health check configured.

To view application logs:

```bash
docker compose logs
```

To follow logs continuously:

```bash
docker compose logs -f
```

Press `Ctrl+C` to stop following the logs. This does not stop the containers.

## 12. Default security configuration

This project applies predefined security controls through Docker Compose and Nginx.

### Container resource limits

| Service | Memory limit | CPU limit | PID limit |
|---|---:|---:|---:|
| Nginx | 256 MB | 0.5 CPU | 100 |
| PHP-FPM | 1 GB | 1 CPU | 100 |
| MariaDB | 1 GB | 1 CPU | 100 |

These are starter limits for a modest demonstration deployment. They can be adjusted in `compose.yaml` according to the host's resources and application workload.

### Container security

- `no-new-privileges:true` is enabled for all three services.
- Privileged container mode is disabled.
- PHP-FPM workers run as `www-data`.
- MariaDB runs as its dedicated `mysql` user.
- Frontend and backend networks are separated.
- Database storage persists in a Docker-managed volume.

### Nginx protections

- Direct access to Drupal settings files is blocked.
- PHP execution inside uploaded files is blocked.
- Hidden files are blocked, except permitted `.well-known` paths.
- Drupal requests are routed through PHP-FPM.

### Health checks

- MariaDB checks database connectivity and InnoDB initialization.
- PHP-FPM uses its ping endpoint.
- Nginx waits for PHP-FPM to become healthy.
- PHP-FPM waits for MariaDB to become healthy.

## 13. Useful Docker commands

| Task | Command |
|---|---|
| Start services | `docker compose up -d` |
| Stop services | `docker compose stop` |
| Start stopped services | `docker compose start` |
| Restart services | `docker compose restart` |
| View status | `docker compose ps` |
| View logs | `docker compose logs` |
| Follow logs | `docker compose logs -f` |
| Stop and remove containers | `docker compose down` |
| Rebuild images | `docker compose build` |

**Important:** `docker compose down` preserves your named database volume.

Do not use `docker compose down -v` unless you deliberately want to delete the database volume and its stored data.

## 14. Troubleshooting

### Docker is not running

Open Docker Desktop and wait until its engine has started.

### Port 8080 is already in use

Another application may already be using port 8080.

Change the port mapping in `compose.yaml`:

```yaml
ports:
  - "127.0.0.1:8081:80"
```

Then restart the services:

```bash
docker compose up -d
```

Open:

http://localhost:8081

### Drupal cannot connect to MariaDB

Check the service status:

```bash
docker compose ps
```

View MariaDB logs:

```bash
docker compose logs mariadb
```

Confirm that the database name, username and password in `.env` match the values used during the Drupal installation.

### Drupal dependencies are missing

Run:

```bash
docker compose run --rm --no-deps php composer install
```

Then restart:

```bash
docker compose up -d
```

### View more detailed logs

```bash
docker compose logs nginx
docker compose logs php
docker compose logs mariadb
```

## 15. Data persistence

The MariaDB database is stored in a named Docker volume.

This means database data is retained when containers are stopped or recreated.

The Drupal application files are stored in the project directory on your computer.

Keep a backup of your project files and database before making major changes.

## 16. Project architecture

```text
                 Web Browser
                      |
                      |
               localhost:8080
                      |
                      v
              +---------------+
              |     Nginx     |
              |  Web Server   |
              +---------------+
                      |
                      |
                Frontend Network
                      |
                      v
              +---------------+
              |    PHP-FPM    |
              |    Drupal     |
              +---------------+
                      |
                      |
                 Backend Network
                      |
                      v
              +---------------+
              |    MariaDB    |
              |   Database    |
              +---------------+
                      |
                      v
              Persistent Volume
```

## 17. Scope and production considerations

This repository provides a local Drupal deployment and demonstrates containerization, service orchestration, networking, resource management and baseline container security.

It is not a complete production hosting solution.

Before exposing a deployment to the public internet, additional work is required, including HTTPS/TLS, production secret management, backup and restore procedures, monitoring, host security and workload-specific resource tuning.

The current Nginx port is deliberately bound to `127.0.0.1`, so it is accessible from the local computer rather than directly exposed on all host network interfaces.

## Author

**Meril Jeffrey John**

GitHub: https://github.com/merilturock/

Repository: https://github.com/merilturock/docker-drupalmeriljohn

*****-------------------------------------------------------*****
