# Temporal + Ruby 3.2 (temporalio gem) via Docker Compose

This repository provides a minimal Docker Compose setup to run a local Temporal server and a Ruby 3.2 container with the `temporalio` gem.

## Services
- Temporal server (listens on `localhost:7233`)
- Temporal UI (available at `http://localhost:8080`)
- Ruby 3.2 app container (with Bundler and the `temporalio` gem)

## Prerequisites
- Docker and Docker Compose available on your system

## Quick start

```bash
# From the repo root
docker compose up -d temporal-postgres temporal temporal-ui

# Build and start the Ruby container (runs idle, ready for exec)
docker compose up -d --build ruby-app

# Verify Ruby can load the gem and see the Temporal address
docker compose exec ruby-app ruby /app/main.rb
```

You should see output similar to:

```
Temporalio gem loaded. Target Temporal server: temporal:7233
Temporalio gem version: x.y.z
```

## Interactive shell

### Initialize a worker
```bash
docker compose exec ruby-app ruby /app/worker.rb
```

### Execute a Workflow
```bash
docker compose exec ruby-app sh

#Inside the container
bundle exec ruby /app/execute_workflow.rb
```

## Notes
- The Ruby container mounts `./ruby/app` into `/app` for easy live editing.
- Bundler installs gems into a named volume `bundle` to cache dependencies across rebuilds.
- The Ruby container uses the `TEMPORAL_ADDRESS` env var to target the server (`temporal:7233` by default).

## Stopping

```bash
docker compose down -v
```
