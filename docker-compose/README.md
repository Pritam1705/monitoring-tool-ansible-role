# o11y-docker-compose

A small, local observability stack created with Docker Compose. This repository includes VictoriaMetrics, Grafana, Loki, vmalert, and optional agents (vmagent, fluent-bit, node-exporter).

## Overview

This project is organized into two main components:

-   **`servers/`**: Contains the core observability stack, including VictoriaMetrics, Grafana, and Loki. The services are defined in `servers/docker-compose.yml`.
-   **`agents/`**: Contains configurations for various agents (e.g., `vmagent`, `fluent-bit`) that collect and forward telemetry data to the server components.

Key features:

-   Persistent host volumes are mounted under the `/data` directory (e.g., `/data/victoriametrics-storage`, `/data/loki-storage`).
-   Each directory (`servers/`, `agents/`) contains a `Makefile` with convenience targets to manage the stack.

## Prerequisites

- Docker and Docker Compose installed on the host (Docker Engine >= 20.x recommended).

### Optional: Docker Log Forwarding

To forward container logs to Fluentd automatically, you can configure the Docker daemon.

1.  Edit or create the Docker daemon configuration file at `/etc/docker/daemon.json`:

```json
{
  "log-driver": "fluentd",
  "log-opts": {
    "fluentd-address": "127.0.0.1:24224",
    "fluentd-async": "true",
    "fluentd-retry-wait": "1s",
    "fluentd-max-retries": "10",
    "tag": "docker.{{.Name}}"
  }
}
```

If you modify `/etc/docker/daemon.json` restart Docker:

```bash
sudo systemctl restart docker.socket
sudo systemctl restart docker
```

Note: changing the daemon logging driver may require restarting application containers.

## Server
Use servers directory to setup the Grafan, Victoriametrics, loki

```bash
cd servers
make all
```

## Agents
To setup agent running follwong command 

update the make file with victoriametrics and loki server ip 

```bash
cd agents
make all
```
