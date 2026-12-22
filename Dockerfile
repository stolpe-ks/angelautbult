# Static site served by Caddy behind Dokku's nginx. Rebuild regularly for base image patches.
FROM caddy:2-alpine
COPY Caddyfile /etc/caddy/Caddyfile
COPY public/ /srv/site/
USER nobody
EXPOSE 5000
