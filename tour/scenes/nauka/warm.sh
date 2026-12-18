# off camera: the tour's Docker must be up (fakes/docker/dind.sh up, run once before recording)
DOCKER_HOST=unix:///run/user/$(id -u)/vayu-dind/docker.sock docker ps >/dev/null 2>&1 || echo "the tour's Docker isn't up: run fakes/docker/dind.sh up" >&2
