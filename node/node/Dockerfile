FROM manjaro/my-base:latest

#########
# *** Use root user *** 
USER root
# *** Update packages base ***
RUN pacman -Syu --noconfirm
#########

#########
# *** NodeJs, yarn and nodemon ***
RUN pacman -Syy --noconfirm --needed nodejs npm yarn
RUN npm install -g nodemon
#########

#########
# *** Chromium (needed for Electron) ***
RUN pacman -Syy --noconfirm --needed chromium
#########

#########
# *** clean install dir ***
RUN rm -f /var/cache/pacman/pkg/*
#########

#########
# *** builder user ***
# user 'builder' can be used as the running user for applications prohibiting root usage (pacman)
# Default build from https://github.com/manjaro/manjaro-docker
RUN id -u builder &>/dev/null || (useradd -d /builder -m builder && \
	echo "builder ALL=(ALL) NOPASSWD: ALL" >>/etc/sudoers) 
# Add builder to video group, needed by electron ;)
RUN usermod -a -G video builder
#########

#########
# *** Start up script ***
COPY ./config/start.sh /usr/local/bin/node-start.sh
# Rendre le script exécutable
RUN chmod +x /usr/local/bin/node-start.sh
# Start up script to finish configuration and run services
# Do not edit this line !
CMD ["/usr/local/bin/node-start.sh"]
#########

# #########
# *** Configure user
USER builder
# # Oh My Bash
# RUN bash -c "$(curl -fsSL https://raw.githubusercontent.com/ohmybash/oh-my-bash/master/tools/install.sh)"
# COPY ./config/bashrc /builder/.bashrc
# # Setup emacs
# RUN echo "(setq make-backup-files nil)" > /builder/.emacs
# # Create directory to develop
# RUN mkdir /builder/projects
# RUN mkdir /builder/oclock
# # Create www directory for apache user dir 
# RUN mkdir /builder/www
# # Default apache file
# RUN echo "<h2>Hello Manjaro from Builder</h2>" > /builder/www/index.php && \
# 	echo "<?php phpinfo(); ?>" >> /builder/www/index.php
# # Setup read access for apache
# RUN sudo chmod -R 755 /builder
# RUN sudo chown -R builder:builder /builder
# #########