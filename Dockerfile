FROM nginx:alpine

# Remove default config and add ours
RUN rm /etc/nginx/conf.d/default.conf
COPY school-homepage.conf /etc/nginx/conf.d/school-homepage.conf

# Copy site files (place this Dockerfile next to index.html, or adjust the path)
COPY school-homepage-main/ /var/www/school-homepage/

EXPOSE 8080
CMD ["nginx", "-g", "daemon off;"]
