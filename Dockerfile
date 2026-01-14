# Dockerfile for Quartz static site generator
FROM node:18-alpine

# Install git (required by Quartz)
RUN apk add --no-cache git

# Set working directory
WORKDIR /app

# Clone Quartz v4
RUN git clone https://github.com/jackyzha0/quartz.git . && \
    npm install

# Copy config files
COPY quartz.config.ts ./
COPY quartz.layout.ts ./

# Expose port
EXPOSE 8080

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD wget --quiet --tries=1 --spider http://localhost:8080 || exit 1

# Start command - build and serve
CMD ["sh", "-c", "npx quartz build --serve --port 8080"]
