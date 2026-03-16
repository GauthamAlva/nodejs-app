# Use official Node.js image
FROM node:18

# Create app directory inside container
WORKDIR /usr/src/app

# Copy package files first (for caching dependencies)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the application code
COPY . .

# Expose the port (change if your app uses another port)
EXPOSE 3000

# Run the application
CMD ["node", "index.js"]