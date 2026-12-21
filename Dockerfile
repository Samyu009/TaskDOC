
# Use nginx as the web server
FROM nginx:latest

# Copy our webpage into nginx
COPY sam.html /usr/share/nginx/html/sam.html

# Nginx uses port 80
EXPOSE 80
