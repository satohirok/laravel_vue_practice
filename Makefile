.PHONY: up down build shell artisan

up:
	docker compose up -d

down:
	docker compose down

build:
	docker compose build --no-cache

# Laravel セットアップ（初回のみ）
laravel-install:
	docker compose run --rm php composer create-project laravel/laravel . --prefer-dist
	docker compose run --rm php cp .env.example .env
	docker compose run --rm php php artisan key:generate
	docker compose run --rm php php artisan migrate

# Vue/Vite セットアップ（初回のみ）
vue-install:
	docker compose run --rm node sh -c "npm create vite@latest . -- --template vue && npm install"

shell:
	docker compose exec php bash

artisan:
	docker compose exec php php artisan $(cmd)

migrate:
	docker compose exec php php artisan migrate

tinker:
	docker compose exec php php artisan tinker
