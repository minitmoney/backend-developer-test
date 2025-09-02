
# Use Node.js LTS
FROM node:18

# Set working directory
WORKDIR /app

# Install app dependencies
COPY package*.json ./
RUN npm install

# Copy app source
COPY . .

# Expose port
EXPOSE 4000

# Start the app
CMD ["npm", "run", "start"]
