# FROM manjaro/my-base:latest





FROM manjarolinux/base:latest

#########
# *** Update packages base ***
RUN pacman -Syu --noconfirm
#########

#########
# *** Basic packages ***
RUN pacman -Syy --noconfirm --needed \
	openssh \
    	base-devel \
    	shadow \
    	git \
    	git-lfs \
    	cmake \
    	libseccomp \
    	libtool \
    	python-pip
#########

# #########
# # *** Php and composer ***
# RUN pacman -Syy --noconfirm --needed php composer
# COPY ./config/php.ini /etc/php/php.ini
# #########

# #########
# # *** Apache and Php module ***
# RUN pacman -Syy --noconfirm --needed apache php-apache
# COPY ./config/httpd.conf /etc/httpd/conf/httpd.conf
# COPY ./config/httpd-userdir.conf /etc/httpd/conf/extra/httpd-userdir.conf
# #########

# #########
# # *** MariaDB Client ***
# RUN pacman -Syy --noconfirm --needed extra/mariadb-clients
# #########

#########
# *** emacs-nox (just because I like him :) *** 
RUN pacman -Syy --noconfirm --needed emacs-nox
#########

#########
# *** clean install dir ***
RUN rm -f /var/cache/pacman/pkg/*
#########

#########
# *** Pacman config ***
# Enable color
RUN sed -i "s/^#Color/Color/" /etc/pacman.conf
#########

#########
# *** root user ***
# Changing root password to... "root" !
# Be carefull with that !
RUN echo "root:root" | chpasswd
# Setup bashrc
RUN echo "cd /root ;" > /root/.bashrc
# Setup emacs
RUN echo "(setq make-backup-files nil)" > /root/.emacs
# Oh My Bash
RUN bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)"
COPY ./config/bashrc /builder/.bashrc
#########

#########
# *** builder user ***
# user 'builder' can be used as the running user for applications prohibiting root usage (pacman)
# Default build from https://github.com/manjaro/manjaro-docker
# RUN id -u builder &>/dev/null || (useradd -d /builder -m builder && \
# 	echo "builder ALL=(ALL) NOPASSWD: ALL" >>/etc/sudoers) 
# # Add builder to video group, needed by electron ;)
# RUN usermod -a -G video builder
#########

#########
# # *** Start up script ***
# COPY ./config/apache-start.sh /usr/local/bin/apache-start.sh
# # Rendre le script exécutable
# RUN chmod +x /usr/local/bin/apache-start.sh
# # Start up script to finish configuration and run services
# # Do not edit this line !
# CMD ["/usr/local/bin/apache-start.sh"]
#########

#########
# *** Configure user
# USER builder
# Oh My Bash
# RUN bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)"
# COPY ./config/bashrc /builder/.bashrc
# Setup emacs
# RUN echo "(setq make-backup-files nil)" > /builder/.emacs
# Create directory to develop
# RUN mkdir /dev/project
# Create www directory for apache user dir 
# RUN mkdir /builder/www
# # Default apache file
# RUN echo "<h2>Hello Manjaro from Builder</h2>" > /builder/www/index.php && \
# 	echo "<?php phpinfo(); ?>" >> /builder/www/index.php
# Setup read access for apache
# RUN sudo chmod -R 755 /builder
# RUN sudo chown -R builder:builder /builder
#########




#########
# *** Use root user *** 
# USER root
#########
# *** Php and composer ***
RUN pacman -Syy --noconfirm --needed php composer
#########
# *** Install WP-CLI ***
RUN curl -O https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp
# *** Install wordpress dependancies ***
RUN pacman -Syy --noconfirm --needed extra/php-imagick
#########
COPY ./config/php.ini /etc/php/php.ini
#########

#########
# *** Npm ***
RUN pacman -Syy --noconfirm --needed npm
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
# USER builder
# Create www directory for apache user dir 
# RUN mkdir /builder/www
# Default apache file
# Access with http://localhost:8080/~builder/
# RUN echo "<h2>Hello Manjaro from Builder</h2>" > /builder/www/index.php && \
# 	echo "<?php phpinfo(); ?>" >> /builder/www/index.php
#########