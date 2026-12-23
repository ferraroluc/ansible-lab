#!/usr/bin/env bash
# Usage: ./lab.sh up|down
# Variables: NODES (default 3), SSH_KEY (default ~/.ssh/id_ed25519.pub)
set -euo pipefail

cd "$(dirname "$0")"
image=ansible-lab
nodes=${NODES:-3}
key=${SSH_KEY:-$HOME/.ssh/id_ed25519.pub}

down() {
  docker ps -aq --filter "label=$image" | xargs -r docker rm -f >/dev/null
}

case "${1:-}" in
  up)
    docker build -t "$image" --build-arg "SSH_PUBLIC_KEY=$(cat "$key")" .
    down
    echo "[lab]" > inventory.ini
    for i in $(seq 1 "$nodes"); do
      docker run -d --name "$image-$i" --label "$image" "$image" >/dev/null
      ip=$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' "$image-$i")
      echo "node$i ansible_host=$ip ansible_user=root" >> inventory.ini
    done
    cat inventory.ini
    ;;
  down)
    down
    rm -f inventory.ini
    ;;
  *)
    echo "Usage: $0 up|down" >&2
    exit 1
    ;;
esac
