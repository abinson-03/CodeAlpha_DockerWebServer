# ===========================================
# CodeAlpha DevOps Internship - Task 4
# Dockerfile for Nginx Web Server
# ===========================================

# Step 1: Use the official Nginx image based on Alpine Linux (small & fast)
# "Alpine" is a tiny Linux distribution (~5MB), perfect for containers
FROM nginx:alpine

# Step 2: Add labels (metadata) to the image
LABEL maintainer="Abinson Babu"
LABEL description="CodeAlpha DevOps Internship - Web Server using Docker"
LABEL version="1.0"

# Step 3: Copy our custom HTML page into Nginx's web root directory
# Nginx serves files from /usr/share/nginx/html/ by default
COPY html/ /usr/share/nginx/html/

# Step 4: Copy custom Nginx configuration
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Step 5: Expose port 80 (tells Docker this container listens on port 80)
EXPOSE 80

# Step 6: Health check - Docker will periodically check if the server is healthy
# It sends a request to localhost every 30 seconds
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget --no-verbose --tries=1 --spider http://localhost/ || exit 1

# Step 7: Start Nginx in the foreground (required for Docker)
# "-g daemon off;" prevents Nginx from running in background
CMD ["nginx", "-g", "daemon off;"]
