# 1. Use official Node.js image
FROM node:20-alpine

# 2. Create app directory
WORKDIR /app

# 3. Copy dependency files
COPY package*.json ./

# 4. Install dependencies
RUN npm install --production

# 5. Copy source code
COPY src ./src

# 6. Expose port
EXPOSE 3000

# 7. Start application
CMD ["npm", "start"]