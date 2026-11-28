# Mindmesh: one container serving the API and the built web app on a single origin.
#   docker build -t mindmesh .
#   docker run -p 4000:4000 --env-file backend/.env -e NODE_ENV=production mindmesh
# Persist uploads by mounting a volume at /app/backend/uploads.

# ── Build stage: install everything and build the frontend ────────────────
FROM node:24-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
COPY frontend/package.json frontend/
COPY backend/package.json backend/
# Skip the MongoDB binary download used only by tests.
ENV MONGOMS_DISABLE_POSTINSTALL=1
RUN npm ci --ignore-scripts
COPY frontend frontend
RUN npm run build -w frontend

# ── Runtime stage: production dependencies, server source, built client ──
FROM node:24-alpine
ENV NODE_ENV=production \
    PORT=4000 \
    SERVE_CLIENT=true \
    CLIENT_DIST=/app/frontend/dist \
    UPLOAD_DIR=/app/backend/uploads
WORKDIR /app
COPY package.json package-lock.json ./
COPY frontend/package.json frontend/
COPY backend/package.json backend/
RUN npm ci --omit=dev --workspace backend --include-workspace-root=false --ignore-scripts && npm cache clean --force
COPY backend/src backend/src
COPY backend/scripts backend/scripts
COPY --from=build /app/frontend/dist frontend/dist
RUN mkdir -p backend/uploads && chown -R node:node backend/uploads
USER node
WORKDIR /app/backend
EXPOSE 4000
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s CMD wget -qO- http://127.0.0.1:4000/api/health || exit 1
CMD ["node", "src/index.js"]
