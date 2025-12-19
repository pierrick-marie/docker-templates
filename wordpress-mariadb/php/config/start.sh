#!/bin/sh

echo "** Configuring Php container..."

# Start apache
sudo apachectl start &&

echo "** Php container is ready!"

# End of script
# Start bash to keep running
bash

