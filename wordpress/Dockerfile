FROM wordpress:latest

# Increase upload limit
COPY ./config/uploads.ini /usr/local/etc/php/conf.d/uploads.ini

# Increase timeout before comment /* That's all, stop editing! Happy publishing. */ in /usr/src/wordpress/wp-config-sample.php
RUN sed -i "/* That's all, stop editing! Happy publishing. */i define('WP_HTTP_TIMEOUT', 600);" /usr/src/wordpress/wp-config-sample.php