#!/bin/bash
echo "Preparing WordPress + MySQL application..."

# 1. Create a custom network
docker network create wp_network

# 2. Create a persistent volume for MySQL
docker volume create mysql_data

# 3. Pull required images
docker pull mysql:5.7
docker pull wordpress:latest

echo "Preparation complete."
echo "Network: wp_network"
echo "Volume: mysql_data"
