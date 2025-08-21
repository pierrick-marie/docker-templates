FROM manjaro/my-base:latest

#########
# *** Use root user *** 
USER root
# *** Php and composer ***
RUN pacman -Syy --noconfirm --needed php composer
COPY ./config/php.ini /etc/php/php.ini
#########

#########
# *** Apache and Php module ***
RUN pacman -Syy --noconfirm --needed apache php-apache
COPY ./config/httpd.conf /etc/httpd/conf/httpd.conf
COPY ./config/httpd-userdir.conf /etc/httpd/conf/extra/httpd-userdir.conf
#########

#########
# *** MariaDB Client ***
RUN pacman -Syy --noconfirm --needed extra/mariadb-clients
#########

#########
# *** clean install dir ***
RUN rm -f /var/cache/pacman/pkg/*
#########

#########

# Default apache file
RUN echo "<h2>Hello Manjaro from Root</h2>" > /srv/http/index.php && \
	echo "<?php phpinfo(); ?>" >> /srv/http/index.php
#########

#########
# *** Start up script ***
COPY ./config/start.sh /usr/local/bin/apache-start.sh
# Rendre le script exécutable
RUN chmod +x /usr/local/bin/apache-start.sh
# Start up script to finish configuration and run services
# Do not edit this line !
CMD ["/usr/local/bin/apache-start.sh"]
#########

#########
# *** builder user ***
USER builder
# Create www directory for apache user dir 
RUN mkdir /builder/www
# Default apache file
RUN echo "<h2>Hello Manjaro from Builder</h2>" > /builder/www/index.php && \
	echo "<?php phpinfo(); ?>" >> /builder/www/index.php
#########