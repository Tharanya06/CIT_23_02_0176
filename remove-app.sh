#!/bin/bash
echo "Removing WordPress + MySQL application..."

# Stop containers if running
docker stop wordpress_app mysql_db 2>/dev/null

# Remove containers
docker rm wordpress_app mysql_db 2>/dev/null

# Remove network
docker network rm wp_network 2>/dev/null

# Remove volume (this deletes the MySQL data permanently)
docker volume rm mysql_data 2>/dev/null

# Optionally remove pulled images
docker rmi wordpress:latest mysql:5.7 2>/dev/null

echo "Application and all resources removed."
