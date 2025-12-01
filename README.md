# Symfony Docker Compose (sample)

This is a minimal Docker Compose setup for a Symfony project with three services:

- `symfony` — PHP-FPM (Symfony app)
- `database` — MySQL 8.0
- `nginx` — Nginx reverse proxy serving `public/`

Quick start:

```bash
# build and run containers
make up-build

# enter to symfony container
make bash

# inside bash container, run the symfony command to create a project
symfony new my_project

# open in browser
# http://localhost:8080
```

Environment variables are in `.env.example`. Copy to `.env` to override database credentials.

Notes:
- The app root is mounted at `/var/www/html`. Nginx serves `public/`.
- MySQL data is persisted in the `db_data` named volume.
