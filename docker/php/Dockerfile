
FROM php:8.3-fpm

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Install system libraries required by PHP extensions
RUN apt-get update && apt-get install -y --no-install-recommends \
    libfcgi-bin \
    libfreetype6-dev \
    libicu-dev \
    libjpeg62-turbo-dev \
    libonig-dev \
    libpng-dev \
    libxml2-dev \
    libzip-dev \
    && rm -rf /var/lib/apt/lists/*

# Configure GD image processing
RUN docker-php-ext-configure gd \
    --with-freetype \
    --with-jpeg

# Install PHP extensions
RUN docker-php-ext-install -j"$(nproc)" \
    gd \
    intl \
    mbstring \
    opcache \
    pdo_mysql \
    xml \
    zip

WORKDIR /var/www/html

# Configure PHP-FPM healthcheck
COPY docker/php/www.conf /usr/local/etc/php-fpm.d/zz-healthcheck.conf
COPY docker/php/healthcheck.sh /usr/local/bin/php-healthcheck

RUN chmod +x /usr/local/bin/php-healthcheck

# Add Drupal initialization script
COPY docker/php/entrypoint.sh /usr/local/bin/drupal-entrypoint

RUN chmod +x /usr/local/bin/drupal-entrypoint

ENTRYPOINT ["drupal-entrypoint"]

CMD ["php-fpm"]
