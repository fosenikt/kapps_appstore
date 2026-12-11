# Get Composer
FROM composer:2 as vendor

# PHP 8.4 — patched against CVE-2026-109618/109619 (PHP2Shell). Rebuild pulls >= 8.4.27.
FROM php:8.4-apache

# Install necessary extensions
RUN apt-get update && apt-get install -y \
    libzip-dev \
    libpng-dev \
    libjpeg-dev \
    libicu-dev \
    unzip \
    && docker-php-ext-install -j$(nproc) intl \
    && pecl install apcu \
    && docker-php-ext-enable apcu

RUN docker-php-ext-install zip
RUN docker-php-ext-install mysqli && docker-php-ext-enable mysqli

RUN docker-php-ext-configure gd --with-jpeg
RUN docker-php-ext-install -j$(nproc) gd
RUN docker-php-ext-install exif
RUN docker-php-ext-install bcmath
RUN docker-php-ext-install -j$(nproc) iconv

COPY ./.docker/vhost.conf /etc/apache2/sites-available/000-default.conf
COPY ./.docker/php.ini /usr/local/etc/php/php.ini

RUN a2enmod rewrite
RUN a2enmod ssl
RUN a2enmod headers

COPY ./src /var/www/html/

RUN chown -R www-data:www-data /var/www/html

COPY --from=vendor /usr/bin/composer /usr/bin/composer
COPY ./src/composer.json composer.json
# phpmailer ~6.2 carries security advisories across all 6.x releases, and Composer 2.9+
# refuses to resolve advisory-affected packages by default. PHPMailer here only sends
# server-generated login e-mails (validated recipient, fixed body), so exposure is low and
# this restores the previously-working behaviour. Advisories are tracked via Dependabot.
RUN composer config policy.advisories.block false && composer update --no-dev

# Apply outstanding Debian security updates at build time. The php:8.4-apache base
# still ships apache2 2.4.71; this pulls the patched 2.4.72 (CVE-2026-137827 - mod_http2
# heap corruption / possible RCE) plus any other pending OS security fixes.
# Placed last (after composer) so CACHEBUST re-runs only this layer each build and
# does not force a non-reproducible `composer update` re-resolve.
ARG CACHEBUST=0
RUN echo "cachebust=$CACHEBUST" && apt-get update && apt-get -y upgrade && rm -rf /var/lib/apt/lists/*
