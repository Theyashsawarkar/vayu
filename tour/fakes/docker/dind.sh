#!/bin/bash
# A Docker of the tour's own: Docker-in-Docker in one container (vayu-tour-dind), its socket in this folder, holding only
# made-up stacks (stack/: shop and blog), built from images already on this machine (saved and loaded, no download).
# The user's own containers are never seen: tools point DOCKER_HOST at this socket.  dind.sh up | down
D=$(cd "$(dirname "$0")" && pwd); RUN=/run/user/$(id -u)/vayu-dind;   # (a short path: unix sockets have a length limit)
 export DOCKER_HOST=unix://$RUN/docker.sock
IMAGES="nginx:1-alpine node:24-alpine postgres:17-alpine redis:7-alpine alpine:3.24 nginxinc/nginx-unprivileged:1.31-alpine"
case $1 in
up)
  mkdir -p "$RUN"
  env -u DOCKER_HOST docker rm -f vayu-tour-dind >/dev/null 2>&1
  env -u DOCKER_HOST docker run -d --privileged --name vayu-tour-dind -v "$RUN:/var/run" -e DOCKER_TLS_CERTDIR= docker:dind >/dev/null
  for _ in $(seq 60); do docker info >/dev/null 2>&1 && break; env -u DOCKER_HOST docker exec vayu-tour-dind chmod 666 /var/run/docker.sock 2>/dev/null; sleep 1; done
  env -u DOCKER_HOST docker exec vayu-tour-dind chmod 666 /var/run/docker.sock
  [ -n "$(docker images -q nginx:1-alpine)" ] || env -u DOCKER_HOST docker save $IMAGES | docker load -q
  # compose runs inside the tour's Docker, from a made-up home (/home/dev/code/<project>), so the folder tools show is
  # that, never this machine's own paths
  env -u DOCKER_HOST docker exec vayu-tour-dind mkdir -p /home/dev/code
  env -u DOCKER_HOST docker cp "$D/stack/shop" vayu-tour-dind:/home/dev/code/shop
  env -u DOCKER_HOST docker cp "$D/stack/blog" vayu-tour-dind:/home/dev/code/blog
  env -u DOCKER_HOST docker exec -w /home/dev/code/shop vayu-tour-dind docker compose -p shop up -d --quiet-pull 2>&1 | tail -1
  env -u DOCKER_HOST docker exec -w /home/dev/code/blog vayu-tour-dind docker compose -p blog up -d 2>&1 | tail -1
  docker run --name shop-migrate --label com.docker.compose.project=shop alpine:3.24 sh -c 'echo migrated 12 tables' >/dev/null 2>&1
  docker ps -a --format '{{.Names}}\t{{.Status}}'
  ;;
down) env -u DOCKER_HOST docker rm -f -v vayu-tour-dind >/dev/null 2>&1; echo down ;;
esac
