#!/bin/sh
set -eu

mkdir -p /dados /opt/sei/temp /opt/sip/temp
chown -R www-data:www-data /dados /opt/sei/temp /opt/sip/temp

exec docker-php-entrypoint "$@"

