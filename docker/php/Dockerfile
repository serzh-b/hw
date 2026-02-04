FROM php:8.3-fpm

ENV TZ="Asia/Atyrau"

RUN apt-get update && apt-get install -y \
    libmcrypt-dev \
    libzip-dev \
    libpq-dev \
    supervisor \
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
    && rm -rf /var/lib/apt/lists/*\
    && docker-php-ext-install zip \
    && docker-php-ext-configure pcntl --enable-pcntl \
    && docker-php-ext-configure pgsql -with-pgsql=/usr/local/pgsql \
    && docker-php-ext-install pgsql pdo_pgsql pcntl bcmath

RUN curl -sS https://getcomposer.org/installer | php \
 && mv composer.phar /usr/local/bin/ \
 && ln -s /usr/local/bin/composer.phar /usr/local/bin/composer

WORKDIR /var/www
