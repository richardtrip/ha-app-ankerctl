#!/usr/bin/with-contenv bashio

PORT=$(bashio::config 'port')

# Zorg dat configuratie en database persistent in /data staan
mkdir -p /data/.ankerctl
ln -sfn /data/.ankerctl /root/.ankerctl

export HOME="/data"
export ANKERCTL_HOST="0.0.0.0"

bashio::log.info "Ankerctl (Go) wordt gestart op poort ${PORT}..."

exec /usr/local/bin/ankerctl webserver --listen "0.0.0.0:${PORT}"
