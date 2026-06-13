FROM php:5.6-apache

ENV APACHE_DOCUMENT_ROOT=/var/www/html \
    SEI_BASE_URL=http://localhost:8080/sei \
    SIP_BASE_URL=http://localhost:8080/sip \
    SEI_DB_HOST=db \
    SEI_DB_PORT=3306 \
    SEI_DB_NAME=sei \
    SEI_DB_USER=sei \
    SEI_DB_PASSWORD=sei \
    SEI_DB_TYPE=MySql \
    SIP_DB_HOST=db \
    SIP_DB_PORT=3306 \
    SIP_DB_NAME=sip \
    SIP_DB_USER=sip \
    SIP_DB_PASSWORD=sip \
    SIP_DB_TYPE=MySql \
    MEMCACHED_HOST=memcached \
    MEMCACHED_PORT=11211 \
    SEI_PRODUCTION=false \
    SIP_PRODUCTION=false

RUN set -eux; \
    printf '%s\n' \
      'deb [trusted=yes] http://archive.debian.org/debian stretch main' \
      'deb [trusted=yes] http://archive.debian.org/debian-security stretch/updates main' \
      > /etc/apt/sources.list; \
    apt-get \
      -o Acquire::Check-Valid-Until=false \
      -o Acquire::AllowInsecureRepositories=true \
      update; \
    mkdir -p /usr/share/man/man1; \
    apt-get install -y --no-install-recommends \
      libfreetype6-dev \
      libicu-dev \
      libjpeg62-turbo-dev \
      libldap2-dev \
      libmcrypt-dev \
      libmemcached-dev \
      libpng-dev \
      default-jre-headless \
      libfontconfig1 \
      libx11-6 \
      libxext6 \
      libxrender1 \
      xfonts-75dpi \
      xfonts-base \
      libxml2-dev \
      zlib1g-dev \
    ; \
    docker-php-ext-configure gd --with-freetype-dir=/usr/include/ --with-jpeg-dir=/usr/include/; \
    docker-php-ext-configure ldap --with-libdir=lib/x86_64-linux-gnu; \
    docker-php-ext-install \
      bcmath \
      gd \
      intl \
      ldap \
      mbstring \
      mcrypt \
      mysqli \
      opcache \
      pdo_mysql \
      soap \
      zip \
    ; \
    pecl install memcache-2.2.7; \
    docker-php-ext-enable memcache; \
    a2enmod rewrite headers expires; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/*

COPY SEI-Fontes-v3.0.0.tar.gz sei-v3.0.11.tar.gz /tmp/
COPY docker/patch-legacy-js.php /tmp/patch-legacy-js.php
COPY docker/css/ /tmp/sei-css/
RUN set -eux; \
    tar -xzf /tmp/SEI-Fontes-v3.0.0.tar.gz -C /opt; \
    tar -xzf /tmp/sei-v3.0.11.tar.gz -C /opt; \
    php /tmp/patch-legacy-js.php; \
    cp /tmp/sei-css/infra-local.css /opt/infra/infra_css/css_local/infra-local.css; \
    cp /tmp/sei-css/menu-local.css /opt/infra/infra_css/css_local/menu-local.css; \
    cp /tmp/sei-css/infra-esquema-local.css /opt/infra/infra_css/css_local/infra-esquema-local.css; \
    cp /tmp/sei-css/infra-local.css /opt/sei/web/css/infra-local.css; \
    cp /tmp/sei-css/menu-local.css /opt/sei/web/css/menu-local.css; \
    cp /tmp/sei-css/infra-esquema-local.css /opt/sei/web/css/infra-esquema-local.css; \
    cp /tmp/sei-css/infra-local.css /opt/sip/web/css/infra-local.css; \
    cp /tmp/sei-css/menu-local.css /opt/sip/web/css/menu-local.css; \
    cp /tmp/sei-css/infra-esquema-local.css /opt/sip/web/css/infra-esquema-local.css; \
    rm -f /tmp/SEI-Fontes-v3.0.0.tar.gz /tmp/sei-v3.0.11.tar.gz; \
    rm -f /tmp/patch-legacy-js.php; \
    rm -rf /tmp/sei-css; \
    mkdir -p /dados /opt/sei/temp /opt/sip/temp; \
    find /opt/sei/bin /opt/sip/bin -type f -exec chmod 755 {} \; ; \
    chown -R www-data:www-data /dados /opt/sei/temp /opt/sip/temp

COPY docker/php/sei.ini /usr/local/etc/php/conf.d/sei.ini
COPY docker/apache/sei.conf /etc/apache2/sites-available/000-default.conf
COPY docker/sei/ConfiguracaoSEI.php /opt/sei/config/ConfiguracaoSEI.php
COPY docker/sei/ConfiguracaoSip.php /opt/sip/config/ConfiguracaoSip.php
COPY docker/entrypoint.sh /usr/local/bin/sei-entrypoint

RUN chmod +x /usr/local/bin/sei-entrypoint

ENTRYPOINT ["sei-entrypoint"]
CMD ["apache2-foreground"]
