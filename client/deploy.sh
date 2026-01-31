#!/bin/bash
set -e

REGISTRY="eddywiz"
IMAGE_NAME="dockerize_create-next-app"

DATE=$(date +%y.%m.%d)
BRANCH=$(git rev-parse --abbrev-ref HEAD)
HASH=$(git rev-parse HEAD | cut -c1-8)

TAG="${DATE}-${BRANCH}-${HASH}"
FULL_IMAGE="${REGISTRY}/${IMAGE_NAME}:${TAG}"

echo "Building image: $FULL_IMAGE"
docker build \
  --build-arg GIT_BRANCH=$BRANCH \
  --build-arg GIT_COMMIT=$HASH \
  -t $FULL_IMAGE .

echo "Pushing to registry..."
docker push "$FULL_IMAGE"

GREEN='\033[0;32m'
NC='\033[0m'
echo -e "Successfully pushed: ${GREEN}${FULL_IMAGE}${NC}"