FROM php:8.3-fpm

ENV TZ="Asia/Atyrau"

# Установка системных зависимостей
RUN apt-get update && apt-get install -y \
    libmemcached-dev \
    zlib1g-dev \
    libzstd-dev \
    libssl-dev \
    pkg-config \
    libpq-dev \
    build-essential \
    && pecl install redis \
    && pecl install memcached \
    && docker-php-ext-enable redis memcached \
    && docker-php-ext-install pdo pdo_pgsql \
    && apt-get purge -y build-essential \
    && apt-get autoremove -y \
    && rm -rf /var/lib/apt/lists/*

# Установка Composer
RUN curl -sS https://getcomposer.org/installer | php \
    && mv composer.phar /usr/local/bin/composer

WORKDIR /var/www