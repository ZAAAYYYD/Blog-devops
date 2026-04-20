#!/usr/bin/env bash
set -euo pipefail

CONTAINER="${CONTAINER:-blog-mongo}"

[[ -f .env ]] && { set -a; source .env; set +a; }

[[ -z "${MONGO_INITDB_ROOT_USERNAME:-}" ]] && { echo "MONGO_INITDB_ROOT_USERNAME manquant" >&2; exit 1; }
[[ -z "${MONGO_INITDB_ROOT_PASSWORD:-}" ]] && { echo "MONGO_INITDB_ROOT_PASSWORD manquant" >&2; exit 1; }

echo "[1/3] conteneur running"
RUNNING=$(docker ps --filter "name=^${CONTAINER}$" --filter "status=running" --format '{{.Names}}')
[[ -z "$RUNNING" ]] && { echo "$CONTAINER pas running" >&2; exit 1; }

echo "[2/3] user non-root"
USER_INSIDE=$(docker exec "$CONTAINER" whoami)
[[ "$USER_INSIDE" == "root" ]] && { echo "tourne en root" >&2; exit 1; }
echo "  -> $USER_INSIDE"

echo "[3/3] blog_db.posts"
docker exec "$CONTAINER" mongosh \
  -u "$MONGO_INITDB_ROOT_USERNAME" \
  -p "$MONGO_INITDB_ROOT_PASSWORD" \
  --authenticationDatabase admin \
  --quiet \
  --eval '
    const posts = db.getSiblingDB("blog_db").posts;
    const count = posts.countDocuments();
    if (count < 5) throw new Error("Moins de 5 posts: " + count);
    print("  -> " + count + " posts");
    printjson(posts.find().limit(2).toArray());
  '

echo "all good"

echo ""
echo "=== All checks passed ==="
