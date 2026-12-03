ARG PHP_VERSION=8.6
FROM php:${PHP_VERSION}-cli

COPY --from=composer:2.9.2 /usr/bin/composer /usr/local/bin/composer

RUN if ! php -r 'exit(extension_loaded("mbstring") ? 0 : 1);'; then \
        apt-get update \
        && apt-get install -y --no-install-recommends libonig-dev \
        && docker-php-ext-install mbstring \
        && rm -rf /var/lib/apt/lists/*; \
    fi
