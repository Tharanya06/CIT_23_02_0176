#!/bin/bash
echo "Stopping WordPress + MySQL application..."

# Stop containers but keep data and configurations
docker stop wordpress_app mysql_db

echo "Application stopped. Data is preserved."
