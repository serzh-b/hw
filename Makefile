build:
	docker compose build

up:
	docker compose up -d

down:
	docker compose down -v

restart:
	docker compose down -v && docker compose up -d

php:
	docker compose exec php bash
