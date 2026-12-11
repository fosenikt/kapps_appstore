# PHP 8.4 — patched against CVE-2026-109618/109619 (PHP2Shell). Rebuild pulls >= 8.4.27.
FROM php:8.6-apache

# Apply outstanding Debian security updates at build time. The php:8.4-apache base
# still ships apache2 2.4.71; this pulls the patched 2.4.72 (CVE-2026-137827 - mod_http2
# heap corruption / possible RCE) plus any other pending OS security fixes.
# CACHEBUST (the CI run id) forces this layer to re-run on every build.
ARG CACHEBUST=0
RUN echo "cachebust=$CACHEBUST" && apt-get update && apt-get -y upgrade && rm -rf /var/lib/apt/lists/*

COPY ./.docker/vhost.conf /etc/apache2/sites-available/000-default.conf

RUN a2enmod rewrite
RUN a2enmod ssl
RUN a2enmod headers

COPY ./src /var/www/html/

COPY ./.docker/entrypoint.sh /usr/local/bin/
RUN ["chmod", "+x", "/usr/local/bin/entrypoint.sh"]
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]