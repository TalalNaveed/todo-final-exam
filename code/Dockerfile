# syntax=docker/dockerfile:1

############################################################
# Stage 1 — install production dependencies
############################################################
FROM node:18-alpine AS deps

# Create app directory
WORKDIR /usr/src/app

RUN apk update

# Copy solution package file(s) first so dependency install
# is cached independently of application source changes
COPY package*.json ./

# Install app dependencies (production only, reproducible)
RUN npm ci --only=production

############################################################
# Stage 2 — runtime image
############################################################
FROM node:18-alpine AS runtime

ENV NODE_ENV=production

# Create app directory
WORKDIR /usr/src/app

# Bring in the already-installed production node_modules
COPY --from=deps /usr/src/app/node_modules ./node_modules

# Copy all files (application source)
COPY . .

# Run as the non-root "node" user that ships with the official image
RUN chown -R node:node /usr/src/app
USER node

# Expose the web app port
EXPOSE 3000

# Command to start the application
CMD ["npm", "start"]
