FROM nginx:latest

COPY sam.html /usr/share/nginx/html/index.html

EXPOSE 80
