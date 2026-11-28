# Production Dockerfile for Vision Opticals on Koyeb
FROM node:20-slim

WORKDIR /app

# Copy package descriptors
COPY package*.json ./

# Install production dependencies
RUN npm ci --only=production

# Copy application code and database
COPY . .

# Ensure data and uploads directories exist
RUN mkdir -p /app/data /app/public/uploads

# Expose Koyeb default port
EXPOSE 8000

ENV PORT=8000
ENV NODE_ENV=production

# Start the full-stack server
CMD ["node", "server/index.js"]
