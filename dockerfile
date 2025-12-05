# Use official node image
FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Copy package.json first (for caching)
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production

# Copy application code
COPY . .

# Expose the port the app will run on
EXPOSE 3000

# Healthcheck (optional)
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s \
  CMD curl -f http://localhost:3000/ || exit 1

# Start command
CMD ["npm", "start"]
