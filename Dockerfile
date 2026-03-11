FROM node:18-alpine as builder

WORKDIR /app

# Copy application files
COPY . .

# Install global http-server (optional, untuk testing)
RUN npm install -g http-server

# Start with nginx as production server
FROM nginx:alpine

WORKDIR /var/www/html

# Copy from builder stage
COPY --from=builder /app .

# Copy nginx configuration
COPY nginx.conf /etc/nginx/nginx.conf

# Expose port
EXPOSE 80

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget --quiet --tries=1 --spider http://localhost/ || exit 1

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
