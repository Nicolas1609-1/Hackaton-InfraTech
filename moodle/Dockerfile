FROM php:8.2-apache

RUN apt-get update && apt-get install -y \
    git unzip curl libzip-dev libicu-dev \
    libpng-dev libjpeg-dev libfreetype6-dev \
    libxml2-dev mariadb-client \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install mysqli pdo_mysql intl zip gd soap exif opcache \
    && a2enmod rewrite

RUN curl -L https://download.moodle.org/download.php/direct/stable405/moodle-latest-405.tgz -o /tmp/moodle.tgz \
    && mkdir -p /usr/src/moodle \
    && tar -xzf /tmp/moodle.tgz -C /usr/src \
    && rm /tmp/moodle.tgz

RUN echo "max_input_vars=5000" > /usr/local/etc/php/conf.d/moodle.ini

COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]

CMD ["apache2-foreground"]
