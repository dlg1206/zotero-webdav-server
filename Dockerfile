FROM debian:trixie-slim AS web_dav
# install apache
RUN apt update && apt install apache2 -y && rm -rf /var/lib/apt/lists/*
# enable DAV features
RUN a2enmod dav dav_fs auth_basic
# init directories
RUN mkdir -p /var/www/zotero /usr/local/apache/var && rm -rf /etc/apache2/sites-enabled/*
# init passwords file
RUN touch /usr/local/apache/var/user.passwd
# set permissions
RUN chown -R www-data:www-data /var/www/zotero /usr/local/apache/var
# copy user config script
COPY user.sh /usr/local/bin/user
# copy config
COPY zotero.conf /etc/apache2/sites-enabled/

# set server name
ARG SERVER_NAME=localhost
RUN echo "ServerName $SERVER_NAME" >> /etc/apache2/apache2.conf

# launch servirce
ENTRYPOINT ["apache2ctl", "-D", "FOREGROUND"]
