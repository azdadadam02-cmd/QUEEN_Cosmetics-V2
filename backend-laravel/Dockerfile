FROM php:8.3-cli

RUN apt-get update && apt-get install -y --no-install-recommends git unzip \
    && docker-php-ext-install pdo_mysql \
    && rm -rf /var/lib/apt/lists/*
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www
COPY composer.json composer.lock ./
RUN composer install --no-dev --no-scripts --no-autoloader --no-interaction
COPY . .
RUN composer dump-autoload --optimize --no-dev && php artisan package:discover

# shortcut: serveur PHP intégré (4 workers), suffisant en local ; passer à php-fpm + nginx pour la production
ENV PHP_CLI_SERVER_WORKERS=4
COPY docker-entrypoint.sh /usr/local/bin/queen-start
# Fins de ligne Windows retirées : sinon « sh » refuse le script
RUN tr -d '\015' < /usr/local/bin/queen-start > /tmp/s && mv /tmp/s /usr/local/bin/queen-start && chmod +x /usr/local/bin/queen-start
EXPOSE 8000
CMD ["queen-start"]
