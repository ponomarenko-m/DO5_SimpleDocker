FROM nginx

WORKDIR /home

COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY server/server.c /home/server.c

RUN apt-get update && \
    apt-get install -y build-essential libfcgi-dev spawn-fcgi && \
    gcc -o server server.c -lfcgi && \
    useradd -m -u 1001 raymondg && \
    chown -R raymondg:raymondg /home /var/cache/nginx /var/log/nginx /var/run && \
    touch /var/run/nginx.pid && \
    find /usr -type f \( -perm -4000 -o -perm -2000 \) -exec chmod ug-s {} + && \
    apt-get remove -y build-essential && \
    apt-get autoremove -y && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

HEALTHCHECK --interval=30s --timeout=3s \
  CMD curl -f http://localhost/ || exit 1

USER raymondg

CMD ["sh", "-c", "spawn-fcgi -p 8080 ./server & nginx -g 'daemon off;'"]