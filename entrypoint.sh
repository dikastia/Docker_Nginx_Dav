#!/bin/sh
set -e

MOUNTED_DIR="/data"
NGINX_USER="nginx"

CURRENT_UID=$(id -u "$NGINX_USER")
CURRENT_GID=$(id -g "$NGINX_USER")

echo "Current Lighttpd user UID: $CURRENT_UID"
echo "Current Lighttpd user GID: $CURRENT_GID"

  # UID가 다르면 변경
if [ "$UID" != "$CURRENT_UID" ]; then
  if getent passwd "$UID" > /dev/null; then
    echo "UID $UID already exists, skipping usermod"
  else
    echo "Changing Lighttpd user UID to: $UID"
    usermod -u "$UID" "$NGINX_USER"
  fi
fi

# GID가 다르면 변경
if [ "$GID" != "$CURRENT_GID" ]; then
  if getent group "$GID" > /dev/null; then
    echo "GID $GID already exists, skipping groupmod"
  else
    echo "Changing Lighttpd user GID to: $GID"
    groupmod -g "$GID" "$NGINX_USER"
  fi
fi

# Nginx 또는 Lighttpd 실행
exec "$@"
