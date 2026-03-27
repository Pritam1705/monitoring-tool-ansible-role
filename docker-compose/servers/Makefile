all: setup up

setup:
	echo "HOST_NAME=$$(hostname)" > .env
	echo "VICTORIA_METRICS_HOST=10.0.8.73" >> .env
	echo "LOKI_HOST=10.0.8.73" >> .env
	@# Ensure host storage directories exist for docker volumes. Creating under /data may require root privileges.
	@sudo mkdir -p /data/loki-storage/ /data/vmagentdata /data/victoriametrics-storage 2>/dev/null || \
		(echo "Unable to create /data/... (permission denied). If needed run: sudo mkdir -p /data/vmagentdata /data/loki-storage/ /data/victoriametrics-storage" && true)
	@# Inform user of result
	@if [ -d /data/vmagentdata ] && [ -d /data/victoriametrics-storage ]; then \
		echo "Created or found: /data/vmagentdata and /data/victoriametrics-storage"; \
	else \
		echo "Directory creation incomplete. Please create them manually with sudo if necessary."; \
	fi

up: setup
	docker compose up -d

down:
	docker compose down

clean: down
	rm -f .env
