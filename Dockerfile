# Minimal Dockerfile
FROM node:18-alpine

WORKDIR /app

# Copy package files
COPY client/package*.json ./client/
COPY server/package*.json ./server/

# Install only production dependencies
RUN cd client && npm install --only=production && npm run build
RUN cd server && npm install --only=production

# Install serve globally
RUN npm install -g serve

# Copy source code
COPY client/ ./client/
COPY server/ ./server/

EXPOSE 3000 5000

CMD sh -c "cd server && node server.js & serve -s client/build -l 3000"