FROM wordpress:php8.4-apache

# Increase upload limit
# COPY ./config/uploads.ini /usr/local/etc/php/conf.d/uploads.ini
COPY ./config/ports.conf /etc/apache2/ports.conf

# Increase execution time
COPY ./config/php.ini /usr/local/etc/php/conf.d/custom.ini

RUN echo "root:root" | chpasswd

RUN apt update

RUN apt upgrade -y

RUN apt install -y npm
RUN apt install -y nano

# RUN apt install -y git

# RUN apt install -y emacs-nox
# RUN echo "(setq make-backup-files nil)" > /root/.emacs

# Oh my bash
RUN bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)"
COPY ./config/bashrc /root/.bashrc

# PHP composer
RUN php -r "copy('https://getcomposer.org/installer', 'composer-setup.php');"
RUN php -r "if (hash_file('sha384', 'composer-setup.php') === 'ed0feb545ba87161262f2d45a633e34f591ebb3381f2e0063c345ebea4d228dd0043083717770234ec00c5a9f9593792') { echo 'Installer verified'.PHP_EOL; } else { echo 'Installer corrupt'.PHP_EOL; unlink('composer-setup.php'); exit(1); }"
RUN php composer-setup.php
RUN php -r "unlink('composer-setup.php');"
RUN mv composer.phar /usr/local/bin/composer

# Wordpress CLI
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
	&& chmod +x wp-cli.phar \
	&& mv wp-cli.phar /usr/local/bin/wp

# To run VScode attached editor
RUN chmod 775 /var/www/
RUN chown root:www-data /var/www