#!/bin/bash
echo "Starting WordPress + MySQL application..."

# 1. Start MySQL container
docker run -d \
  --name mysql_db \
  --network wp_network \
  -e MYSQL_ROOT_PASSWORD=rootpass \
  -e MYSQL_DATABASE=wordpress \
  -e MYSQL_USER=wp_user \
  -e MYSQL_PASSWORD=wp_pass \
  -v mysql_data:/var/lib/mysql \
  --restart unless-stopped \
  mysql:5.7

# 2. Start WordPress container
docker run -d \
  --name wordpress_app \
  --network wp_network \
  -p 8080:80 \
  -e WORDPRESS_DB_HOST=mysql_db:3306 \
  -e WORDPRESS_DB_USER=wp_user \
  -e WORDPRESS_DB_PASSWORD=wp_pass \
  -e WORDPRESS_DB_NAME=wordpress \
  --restart unless-stopped \
  wordpress:latest

echo "Application started."
echo "Access WordPress at: http://localhost:8080"
