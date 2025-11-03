FROM alpine:latest
LABEL org.opencontainers.image.title "Nginx WebDav Server" \
      org.opencontainers.image.version "1.0.0" \
      org.opencontainers.image.source "https://github.com/dikastia/Docker-Nginx_WebDav" \
      org.opencontainers.image.description "Nginx WebDav Server"

RUN apk add --no-cache nginx nginx-mod-http-dav-ext shadow && mkdir -p /data && chown nginx:nginx /data

# WebDAV 설정 파일과 엔트리포인트 스크립트 복사
COPY nginx.conf /etc/nginx/nginx.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 80

# Nginx 실행
ENTRYPOINT ["/entrypoint.sh"]
CMD ["nginx", "-g", "daemon off;"] 