#!/bin/sh
set -e

# Clé d'application : générée une fois puis gardée dans storage/app (volume), sinon les sessions sautent à chaque redémarrage
if [ -z "$APP_KEY" ]; then
  [ -s storage/app/.app_key ] || php -r 'echo "base64:".base64_encode(random_bytes(32));' > storage/app/.app_key
  export APP_KEY="$(cat storage/app/.app_key)"
fi

php artisan migrate --force

# Installation depuis Docker Hub uniquement : comptes de test + données de démo (jamais sur une vraie base)
if [ "$SEED_DEMO" = "1" ]; then
  php artisan db:seed --force
fi

exec php artisan serve --host=0.0.0.0 --port=8000
