# Stage 1: Builder (Composer & dependensi produksi)
FROM php:8.4-cli-alpine3.23 AS builder

WORKDIR /var/www/html

RUN apk add --no-cache git unzip

COPY --from=composer:2.8.12 /usr/bin/composer /usr/bin/composer

COPY composer.json composer.lock ./
RUN composer install \
    --no-dev \
    --no-scripts \
    --no-interaction \
    --prefer-dist \
    --optimize-autoloader

COPY . .

RUN composer dump-autoload --optimize --no-dev \
    && mkdir -p storage/framework/sessions storage/framework/views storage/framework/cache storage/logs bootstrap/cache database \
    && touch database/database.sqlite \
    && php artisan migrate --force

# Stage 2: Runtime (Alpine minimal, non-root USER, HEALTHCHECK)
FROM php:8.4-cli-alpine3.23 AS runtime

WORKDIR /var/www/html

RUN addgroup -g 1000 -S appgroup \
    && adduser -u 1000 -S appuser -G appgroup

COPY --from=builder --chown=appuser:appgroup /var/www/html /var/www/html

USER appuser

EXPOSE 8000

HEALTHCHECK --interval=10s --timeout=3s --start-period=5s --retries=3 \
    CMD wget -qO- http://127.0.0.1:8000/api/status > /dev/null || exit 1

CMD ["php", "artisan", "serve", "--host=0.0.0.0", "--port=8000"]
