FROM wordpress:latest

# Increase upload limit
COPY ./config/uploads.ini /usr/local/etc/php/conf.d/uploads.ini

# Increase timeout before comment /* That's all, stop editing! Happy publishing. */ in /usr/src/wordpress/wp-config-sample.php
RUN sed -i "/* That's all, stop editing! Happy publishing. */i define('WP_HTTP_TIMEOUT', 1000);" /usr/src/wordpress/wp-config-sample.php
# Change default WP-Cron behavior to use real cron jobs
RUN sed -i "/* That's all, stop editing! Happy publishing. */i define('ALTERNATE_WP_CRON', true);" /usr/src/wordpress/wp-config-sample.php

# Install npm
RUN apt update
RUN apt install -y npm
RUN apt install -y git

# Install WP-CLI
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp