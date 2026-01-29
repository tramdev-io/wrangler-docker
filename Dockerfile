FROM node:23-slim

# Prevent npm from writing logs as root-owned files
ENV NPM_CONFIG_LOGLEVEL=warn

# Install wrangler globally
RUN npm install -g wrangler@latest

# Install create-cloudflare
# Currently not help, it still asks to install create-cloudflare when invoke `npm create cloudflare`
RUN npm install -g create-cloudflare@latest

# Create app directory
WORKDIR /app

# Default command (override in docker run if needed)
# CMD ["wrangler"]
CMD ["bash"]

