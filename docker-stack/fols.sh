#!/bin/bash

# Exit immediately if a command exits with a non-zero status
set -e

echo "Creating directory structure for the Docker stack in: $(pwd)"
echo "---------------------------------------------------------"

# 1. Immich
mkdir -p immich/data
mkdir -p immich/postgres
echo "✅ Created Immich directories"

# 2. Nginx Proxy Manager
mkdir -p nginx-proxy-manager/data
mkdir -p nginx-proxy-manager/letsencrypt
echo "✅ Created Nginx Proxy Manager directories"

# 3. Nextcloud
mkdir -p nextcloud/db
mkdir -p nextcloud/html
mkdir -p nextcloud/config
mkdir -p nextcloud/data
echo "✅ Created Nextcloud directories"

# 4. Jellyfin
mkdir -p jellyfin/config
mkdir -p jellyfin/cache
mkdir -p jellyfin/media
echo "✅ Created Jellyfin directories (Note: don't forget to move your media here or change the path in the .yml)"

# 5. Glance
mkdir -p glance/config
# Glance requires a glance.yml file to exist, so we create an empty one to prevent boot errors
touch glance/config/glance.yml
echo "✅ Created Glance directories and placeholder glance.yml"

echo "---------------------------------------------------------"
echo "🎉 All done! You can now place your docker-compose.yml and .env files here."
