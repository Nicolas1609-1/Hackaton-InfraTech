#!/bin/bash

if [ ! -f /var/www/html/index.php ]; then
    cp -R /usr/src/moodle/* /var/www/html/
fi

mkdir -p /var/moodledata

chown -R www-data:www-data /var/www/html
chown -R www-data:www-data /var/moodledata

chmod -R 755 /var/www/html
chmod -R 770 /var/moodledata

exec "$@"
