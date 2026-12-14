#!/usr/bin/env bash
# Smoke test for dgcosenza/librespeed.
# Verifies rootless + read-only + cap_drop ALL execution (uid 1000),
# /empty healthcheck, embedded HTML UI (/), and /getIP JSON endpoint.
set -euo pipefail

IMAGE="${1:-${IMAGE:-dgcosenza/librespeed:latest}}"
NAME="${NAME:-librespeed-smoke}"

cleanup() {
  docker rm -f "$NAME" >/dev/null 2>&1 || true
}
trap cleanup EXIT

echo "== 1. Hardened rootless + read-only run (uid 1000, cap_drop ALL)"
docker run -d --name "$NAME" \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /data:uid=1000,gid=1000,mode=0750 \
  --tmpfs /tmp:noexec,nosuid,size=16m \
  "$IMAGE"

for _ in $(seq 1 25); do
  status="$(docker inspect -f '{{if .State.Health}}{{.State.Health.Status}}{{else}}none{{end}}' "$NAME")"
  [ "$status" = "healthy" ] && break
  [ "$status" = "unhealthy" ] && { docker logs "$NAME"; exit 1; }
  sleep 2
done
test "$(docker inspect -f '{{.State.Health.Status}}' "$NAME")" = "healthy"
test "$(docker exec "$NAME" id -u)" = "1000"

echo "== 2. Verify embedded web UI, /empty, and /getIP"
ROOT_HTML="$(docker exec "$NAME" curl -fsS http://127.0.0.1:8989/)"
grep -qi "LibreSpeed" <<< "$ROOT_HTML"
docker exec "$NAME" curl -fsS -o /dev/null http://127.0.0.1:8989/empty
IP_JSON="$(docker exec "$NAME" curl -fsS http://127.0.0.1:8989/getIP)"
grep -q "processedString" <<< "$IP_JSON"
echo "Smoke test passed."
