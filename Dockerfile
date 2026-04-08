from alpine as builder

ARG VERSION=v1.0.0
#etap 1
RUN echo "#!/bin/sh" > /app.sh && \
    echo "echo \"<h1>Aplikacja Webowa</h1><p>Adres IP serwera: \$(hostname -i)</p><p>Nazwa serwera (hostname): \$(hostname)</p><p>Wersja aplikacji: ${VERSION}</p>\" > /usr/share/nginx/html/index.html" >> /app.sh && \
    chmod +x /app.sh

#etap 2

from nginx:alpine


RUN apk add --update curl && rm -rf /var/cache/apk/*

COPY --from=builder /app.sh /docker-entrypoint.d/99-app.sh

HEALTHCHECK --interval=30s --timeout=30s \
    CMD curl -f http://localhost/ || exit 1