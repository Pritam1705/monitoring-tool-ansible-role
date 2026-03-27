all: setup up

setup:
	echo "HOST_NAME=$$(hostname)" > .env
	echo "VICTORIA_METRICS_HOST=10.0.8.73" >> .env
	echo "LOKI_HOST=10.0.8.73" >> .env

up: setup
	docker compose up -d

down:
	docker compose down

clean: down
	rm -f .env
