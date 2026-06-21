FROM node:20-alpine

# Install Python and core build dependencies
RUN apk add --no-cache python3 make g++ py3-pip

# Create an isolated python virtual environment and install mcpo
RUN python3 -m venv /opt/venv
RUN /opt/venv/bin/pip install --no-cache-dir mcpo

# Set up a working directory and install the package locally instead of globally
WORKDIR /app
RUN npm install @orengrinker/jira-mcp-server

# Expose the proxy bridge port
EXPOSE 8000

# Fix: Force node to run the entrypoint script directly from node_modules
CMD ["/opt/venv/bin/mcpo", "--port", "8000", "--", "node", "/app/node_modules/@orengrinker/jira-mcp-server/dist/index.js"]