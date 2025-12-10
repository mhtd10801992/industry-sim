# Use Node.js base image
FROM node:18-alpine

# Set working directory inside container
WORKDIR /app

# Copy package.json if you have one (skip if not yet)


# Install dependencies (skip if none yet)
RUN npm install || true

# Copy all project files
COPY . .

# Install a simple static server
RUN npm install -g serve

# Expose port 3000
EXPOSE 3000

# Start the app
CMD ["serve", "-s", ".", "-l", "3000"]