# BUILD STAGE
FROM node:20-alpine AS builder

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production && npm cache clean --force

# Copy source code
COPY . .


# PRODUCTION STAGE
FROM node:20-alpine AS production

# Create App directory
WORKDIR /app

# Create non-root user
RUN addgroup -g 1001 -S nodejs && \
  adduser -S vuejs -u 1001

# Copy built application from builder stage 
COPY --from=builder --chown=vuejs:nodejs /app /app

# switch to non-root user
USER vuejs

# expose port
EXPOSE 8080

# add health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD node -e "require('http').get('http://localhost:8080', (res) => { process.exit(res.statusCode === 200 ? 0 : 1) })"

# Start the application 
CMD ["npm", "run", "build"]

