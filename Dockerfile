FROM node:20-bullseye-slim
WORKDIR /app

# Install build deps needed for compiling native modules (sqlite3)
RUN apt-get update \
	&& apt-get install -y --no-install-recommends python3 make g++ build-essential ca-certificates \
	&& rm -rf /var/lib/apt/lists/*

# Install dependencies first (leverage Docker layer caching)
COPY package.json package-lock.json* ./
RUN npm ci --omit=dev

# Copy app source
COPY . .

# Use a writable data directory for SQLite and uploads (Railway volume mount)
ENV DATA_DIR=/data
RUN mkdir -p /data && chown -R node:node /data

USER node
EXPOSE 3000
CMD ["node", "server.js"]
