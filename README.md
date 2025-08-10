# WordPress + MySQL Docker Web App

## Deployment Requirements
- **Docker** (version 20.10+ recommended)  
- **Docker Compose** (optional, but not used in this project)  
- Bash shell (Linux, macOS, or WSL on Windows)  
- Internet connection to pull Docker images  

Make sure Docker daemon/service is running before executing any scripts.

---

## Application Description
This project deploys a WordPress blog website backed by a MySQL database, both running inside Docker containers.  
- WordPress serves the blog UI accessible through a web browser.  
- MySQL stores all blog posts and data persistently.

---

## Network and Volume Details

- **Docker Network:** `wp_network`  
  A custom Docker bridge network that allows communication between WordPress and MySQL containers via container names.

- **Docker Volume:** `mysql_data`  
  A named Docker volume that persists MySQL database files so data remains intact even if containers are stopped or removed.

---

## Container Configuration

- **MySQL Container:**  
  - Image: `mysql:5.7`  
  - Environment Variables:  
    - `MYSQL_ROOT_PASSWORD=rootpass`  
    - `MYSQL_DATABASE=wordpress`  
    - `MYSQL_USER=wp_user`  
    - `MYSQL_PASSWORD=wp_pass`  
  - Uses the `mysql_data` volume mounted at `/var/lib/mysql`  
  - Attached to `wp_network`  
  - Restart policy: `unless-stopped`

- **WordPress Container:**  
  - Image: `wordpress:latest`  
  - Environment Variables:  
    - `WORDPRESS_DB_HOST=mysql_db:3306`  
    - `WORDPRESS_DB_USER=wp_user`  
    - `WORDPRESS_DB_PASSWORD=wp_pass`  
    - `WORDPRESS_DB_NAME=wordpress`  
  - Published port: `8080` (maps container port 80 to host port 8080)  
  - Attached to `wp_network`  
  - Restart policy: `unless-stopped`

---

## Container List and Roles

| Container Name  | Role                  | Description                        |
|-----------------|-----------------------|----------------------------------|
| `mysql_db`      | Database service      | Stores WordPress data persistently|
| `wordpress_app` | Web application       | Serves the WordPress blog on port 8080|

---

## Instructions

### Prepare the environment
Creates the Docker network and volume, and pulls required Docker images:

```bash

# Create application resources
./prepare-app.sh
Preparing app ...

# Run the application
./start-app.sh
Running app ...
The app is available at http://localhost:8080

# Open a web browser and interact with the application

# Pause the application
./stop-app.sh
Stopping app ...

# Delete all application resources
./remove-app.sh
Removed app.
