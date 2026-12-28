# Dockerized Drupal Deployment

A production-oriented, multi-container Drupal deployment built with Docker Compose.

## Project Overview

This project demonstrates the deployment and management of Drupal using a containerized infrastructure architecture.

### Technology Stack

- Docker Engine
- Docker Compose
- Nginx
- PHP-FPM
- MariaDB
- Redis (planned)

### Architecture

```text
                 Linux Host
                     |
                 Nginx :8080
                     |
              Frontend Network
                     |
                  PHP-FPM
                     |
               Backend Network
                     |
                  MariaDB
```

### Project Objectives

- Build a custom PHP-FPM Docker image.
- Configure Nginx as the web server.
- Deploy MariaDB with persistent storage.
- Implement isolated frontend and backend networks.
- Configure service health checks and dependencies.
- Implement database backup and restore procedures.
- Apply container security and resource limits.
- Automate image build validation using GitHub Actions.

### Repository Structure

```text
docker-drupalmeriljohn/
├── database/
│   └── backups/
├── docker/
│   ├── nginx/
│   └── php/
├── docs/
├── scripts/
├── .gitignore
└── README.md
```

### Project Status

**Status:** Initial setup and infrastructure design.

This project is under active development. Features will be documented as they are implemented and tested.

### Author

Meril Jeffrey John  
GitHub: https://github.com/merilturock
