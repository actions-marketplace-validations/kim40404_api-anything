FROM node:22-alpine
LABEL org.opencontainers.image.source="https://github.com/kim40404/api-anything"
LABEL org.opencontainers.image.license="MIT"
LABEL io.modelcontextprotocol.server.name="io.github.kim40404/api-anything"
WORKDIR /app
COPY . .
RUN npm ci && npm run build && npm prune --omit=dev
USER node
ENTRYPOINT ["node", "bin/api-anything.js", "mcp"]
