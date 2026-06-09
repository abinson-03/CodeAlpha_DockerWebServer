# CodeAlpha DevOps Internship — Task 4: Web Server using Docker

## 📋 Project Overview

This project demonstrates deploying and managing a **web server inside a Docker container** as part of the **CodeAlpha DevOps Internship**. It showcases Docker containerization, container lifecycle management, health monitoring, and CI/CD pipelines.

## 🛠️ Technologies Used

| Technology | Purpose |
|-----------|---------|
| **Docker** | Containerization Platform |
| **Nginx** | Web Server (Alpine Linux) |
| **Docker Compose** | Container Orchestration |
| **GitHub Actions** | CI/CD Pipeline |
| **HTML/CSS/JS** | Custom Web Page |

## 📁 Project Structure

```
CodeAlpha_DockerWebServer/
├── Dockerfile                    # Docker image build instructions
├── docker-compose.yml            # Docker Compose configuration
├── nginx.conf                    # Custom Nginx configuration
├── html/
│   └── index.html                # Custom web page served by Nginx
├── .github/workflows/
│   └── docker-ci.yml             # CI/CD pipeline
└── README.md                     # This file
```

## 🚀 How to Run

### Prerequisites
- Docker Desktop installed and running

### Option 1: Using Docker Commands

```bash
# Step 1: Build the Docker image
docker build -t codealpha-webserver .

# Step 2: Run the container
docker run -d -p 8080:80 --name my-webserver codealpha-webserver

# Step 3: Open in browser
# Visit http://localhost:8080
```

### Option 2: Using Docker Compose (Easier)

```bash
# Start the server
docker-compose up -d

# Stop the server
docker-compose down
```

## 🔧 Container Lifecycle Commands

```bash
# View running containers
docker ps

# Stop the container
docker stop my-webserver

# Start the container
docker start my-webserver

# Restart the container
docker restart my-webserver

# View container logs
docker logs my-webserver

# View real-time logs
docker logs -f my-webserver

# Inspect container details
docker inspect my-webserver

# Check container resource usage
docker stats my-webserver

# Remove the container (must be stopped first)
docker stop my-webserver && docker rm my-webserver

# Remove the Docker image
docker rmi codealpha-webserver
```

## 🏥 Health Monitoring

The container includes a built-in **health check** that:
- Runs every **30 seconds**
- Sends an HTTP request to the web server
- Marks the container as **unhealthy** if 3 consecutive checks fail

```bash
# Check container health status
docker inspect --format='{{.State.Health.Status}}' my-webserver
```

## ✅ CI/CD Pipeline

The project includes a **GitHub Actions CI/CD pipeline** (`.github/workflows/docker-ci.yml`) that automatically:

1. **Builds** the Docker image
2. **Runs** the container
3. **Tests** that the web server responds correctly
4. **Logs** container output for debugging
5. **Cleans up** after testing

## 📝 Key Docker Concepts Demonstrated

| Concept | Description |
|---------|-------------|
| **Dockerfile** | Blueprint for building Docker images |
| **Docker Image** | Read-only template for creating containers |
| **Docker Container** | Running instance of an image |
| **Port Mapping** | `-p 8080:80` maps host port to container port |
| **Health Check** | Automatic monitoring of container health |
| **Docker Compose** | Tool for defining multi-container apps |
| **Volume Mounting** | Sharing files between host and container |
| **Container Lifecycle** | Create → Start → Stop → Restart → Remove |

## 👨‍💻 Author

**Abinson Babu** — CodeAlpha DevOps Intern

## 📄 License

This project is created as part of the CodeAlpha DevOps Internship program.
