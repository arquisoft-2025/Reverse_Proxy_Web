# Reverse Proxy with Load Balancer for FE_Web
FROM nginx:1.25-alpine

# Install curl for healthchecks
RUN apk add --no-cache curl

# Create log and SSL directories
RUN mkdir -p /var/log/nginx /etc/nginx/ssl

# Copy nginx configuration
COPY nginx.conf /etc/nginx/nginx.conf

# Copy SSL certificates
COPY ssl/nginx.crt /etc/nginx/ssl/nginx.crt
COPY ssl/nginx.key /etc/nginx/ssl/nginx.key

# Set proper permissions for SSL files
RUN chmod 644 /etc/nginx/ssl/nginx.crt && \
    chmod 600 /etc/nginx/ssl/nginx.key

# Expose ports (HTTP and HTTPS)
EXPOSE 80 443

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
