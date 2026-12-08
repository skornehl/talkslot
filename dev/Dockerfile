# Local test environment (dev/compose.yml): database, Mailpit and PHP + Apache with mod_rewrite/headers (like
# shared hosting). Every image is pinned by its digest, so a moved tag cannot change what CI runs; Dependabot
# (.github/dependabot.yml) proposes new digests. Versions that CI tests:
#   PHP_VERSION      8.5 (default, current) or 8.3 (the minimum, App\Platform)
#   MARIADB_VERSION  11.8 (default, current) or 10.6 (the minimum, App\Health::MIN_MARIADB)
ARG PHP_VERSION=8.5
ARG MARIADB_VERSION=11.8

FROM mariadb:11.8@sha256:f9c8e1499321d4fef75cd16828bfa6e64a108710ab50c27a27e27812f22afc24 AS mariadb-11.8
FROM mariadb:10.6@sha256:75079c0fb96894284d00d035bc4bef94234814f6f6c28b79877bc69d3285d760 AS mariadb-10.6
FROM mariadb-${MARIADB_VERSION} AS db

# Web interface showing all mails sent by the app; its sendmail mode is the mail() transport of the app container
FROM axllent/mailpit:v1.34@sha256:1c0beb8db617aa61841cfcbb166529a6c246f606059038e3b0bf08d609fbfb3d AS mail

FROM php:8.5-apache@sha256:256c25149bca6639f538ece3c5dda90684409227dec546b87ca174950569b8f1 AS php-8.5
FROM php:8.3-apache@sha256:28e8ffe3a7265b554113c252d42f1367edcc7f2d4d925f87c31b8529e1e58fcd AS php-8.3
FROM php-${PHP_VERSION} AS app
# mail(): PHP hands the mail to Mailpit's sendmail replacement (transport "mail", CI job "Minimum platform")
COPY --from=mail /mailpit /usr/local/bin/mailpit
# COVERAGE=1 (CI): line coverage with PCOV, collected by tests/coverage/prepend.php for every request and
# CLI script, merged by tests/coverage/report.php. Development only, never part of the app.
ARG COVERAGE=0
RUN docker-php-ext-install pdo_mysql \
 && printf '%s\n' 'sendmail_path = "/usr/local/bin/mailpit sendmail -S mail:1025"' > /usr/local/etc/php/conf.d/zz-mail.ini \
 && if [ "$COVERAGE" = 1 ]; then \
      pecl install pcov-1.0.12 && docker-php-ext-enable pcov \
      && printf '%s\n' 'pcov.enabled=1' 'pcov.directory=/srv/app' 'pcov.exclude="~/(vendor|tests|dev|build)/~"' \
           'auto_prepend_file=/srv/app/tests/coverage/prepend.php' 'opcache.enable=0' > /usr/local/etc/php/conf.d/zz-coverage.ini; \
    fi \
 && a2enmod rewrite headers \
 && sed -ri 's!/var/www/html!/srv/app/public!g' /etc/apache2/sites-available/*.conf \
 && sed -ri 's!<Directory /var/www/>!<Directory /srv/app/public/>!; s!AllowOverride None!AllowOverride All!g' /etc/apache2/apache2.conf
