FROM nginx

WORKDIR /home

COPY nginx/nginx.conf /etc/nginx/nginx.conf
COPY server/server.c /home/server.c

RUN apt-get update && \
    apt-get install -y build-essential libfcgi-dev spawn-fcgi && \
    gcc -o server server.c -lfcgi && \
    useradd -m -u 1001 raymondg && \
    mkdir -p /var/cache/nginx/client_temp && \
    chown -R raymondg:raymondg /var/cache/nginx && \
    chown -R raymondg:raymondg /var/log/nginx && \
    chown -R raymondg:raymondg /var/run && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

CMD ["sh", "-c", "spawn-fcgi -p 8080 ./server & nginx -g 'daemon off;'"]