#!/bin/bash
set -e

# --------------------------
# Configuration
# --------------------------
CONTAINER_NAME="n8n-app"
VOLUME_NAME="n8n-data"
IMAGE_NAME="n8nio/n8n:stable"
HOST_PORT=5678

# Environment variables
export TZ="Africa/Kigali"
export N8N_RUNNERS_ENABLED="true"
export NGS_FILE_PERMISSIONS="true"

# --------------------------
# Handle existing container
# --------------------------
if [ "$(docker ps -a -q -f name=$CONTAINER_NAME)" ]; then
    echo "Stopping and removing existing container: $CONTAINER_NAME"
    docker stop $CONTAINER_NAME
    docker rm $CONTAINER_NAME
fi

# --------------------------
# Pull the latest stable image
# --------------------------
echo "Pulling the latest stable n8n image..."
docker pull $IMAGE_NAME


# --------------------------
# Ensure volume exists
# --------------------------
if [ ! "$(docker volume ls -q -f name=$VOLUME_NAME)" ]; then
    echo "Creating Docker volume: $VOLUME_NAME"
    docker volume create $VOLUME_NAME
fi

# --------------------------
# Run n8n container in detached mode
# --------------------------
docker run -d \
  --name $CONTAINER_NAME \
  -v $VOLUME_NAME:/home/node/.n8n \
  -e TZ=$TZ \
  -e N8N_RUNNERS_ENABLED=$N8N_RUNNERS_ENABLED \
  -e NGS_FILE_PERMISSIONS=$NGS_FILE_PERMISSIONS \
  -p $HOST_PORT:5678 \
  --restart unless-stopped \
  $IMAGE_NAME


echo "n8n container started in detached mode!"
echo "Access the UI at: http://localhost:$HOST_PORT or http://<server-ip>:$HOST_PORT"