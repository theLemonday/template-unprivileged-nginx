# Use the official unprivileged alpine image (lightweight & secure base)
FROM nginxinc/nginx-unprivileged:alpine-slim

COPY nginx/conf.d/*.conf /etc/nginx/conf.d/

# Expose the high port
EXPOSE 8080

# Start Nginx
CMD ["nginx", "-g", "daemon off;"]
