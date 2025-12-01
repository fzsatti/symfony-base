FROM php:8.2-fpm

RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libicu-dev \
    libxml2-dev \
    libzip-dev \
    libonig-dev \
    autoconf \
    gcc \
    make \
  && docker-php-ext-install pdo_mysql intl xml zip \
  && pecl install xdebug \
  && docker-php-ext-enable xdebug \
  && rm -rf /var/lib/apt/lists/*

# Configure Xdebug defaults (can be overridden at runtime)
RUN printf "xdebug.mode=develop,debug\n" \
 && printf "xdebug.start_with_request=yes\n" \
 && printf "xdebug.client_host=host.docker.internal\n" \
 && printf "xdebug.client_port=9003\n" \
 > /usr/local/etc/php/conf.d/docker-php-ext-xdebug.ini

# Install Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Install Symfony CLI
COPY --link \
    --from=ghcr.io/symfony-cli/symfony-cli:latest \
    /usr/local/bin/symfony /usr/local/bin/symfony

WORKDIR /var/www/html

CMD ["php-fpm"]
