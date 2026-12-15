FROM docker.io/miniflux/miniflux:2.3.6@sha256:80e9be0525e4aa9f73af94eeead7aa95bbbde719539ca0622ff9c344c6c7e4bf AS miniflux

FROM alpine:3.24

RUN apk add --no-cache \
    bash \
    postgresql16 \
    postgresql16-client \
    postgresql16-contrib \
    python3

COPY --from=miniflux /usr/bin/miniflux /usr/bin/miniflux

COPY start.sh /app/start.sh
COPY auth_proxy.py /app/auth_proxy.py
COPY auto_subscribe.py /app/auto_subscribe.py
RUN chmod +x /app/start.sh

RUN mkdir -p /run/postgresql && chown postgres:postgres /run/postgresql

EXPOSE 8080

CMD ["/app/start.sh"]
