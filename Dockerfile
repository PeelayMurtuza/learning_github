FROM node:22-alpine

# Create app directory
WORKDIR /app

# Copy dependency files first 
COPY package*.json ./

# Install dependencies
RUN npm install 

# Copy app source
COPY . .

# App runs on port 3000
EXPOSE 3000

# Start the server
CMD ["node", "index.js"]