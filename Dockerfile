# Stage 1: Build the React frontend
FROM node:18-alpine as build
WORKDIR /app
# Copy frontend package.json
COPY package*.json ./
RUN npm install
# Copy the rest of the frontend source
COPY . .
RUN npm run build

# Stage 2: Build the Node backend
FROM node:18-alpine
WORKDIR /app
# Copy backend package.json
COPY server/package*.json ./server/
WORKDIR /app/server
RUN npm install

# Copy backend source
COPY server/ ./

# Copy built frontend from Stage 1
COPY --from=build /app/dist /app/dist

# Expose Cloud Run default port
EXPOSE 8080

# Environment variables
ENV PORT=8080
ENV NODE_ENV=production

# Start the server
CMD ["node", "server.js"]
