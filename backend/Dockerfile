# ── Stage 1 : Builder ────────────────────────────────────────
FROM node:20-alpine AS builder

WORKDIR /app

COPY package*.json ./
RUN npm install --omit=dev

COPY src/ ./src/

# ── Stage 2 : Production ─────────────────────────────────────
FROM node:20-alpine AS production

# Installer wget pour le healthcheck
RUN apk add --no-cache wget

# Créer un utilisateur non-root
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /app

# Copier uniquement ce qui est nécessaire depuis le builder
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/src ./src
COPY package.json ./

# Variables par défaut (surchargées par docker-compose)
ENV NODE_ENV=production \
    PORT=3000 \
    DB_HOST=database \
    DB_PORT=5432 \
    DB_NAME=tasks \
    DB_USER=postgres \
    DB_PASSWORD=0000

RUN chown -R appuser:appgroup /app
USER appuser

EXPOSE 3000

HEALTHCHECK --interval=15s --timeout=5s --retries=5 --start-period=30s \
    CMD wget -qO- http://localhost:3000/health || exit 1

CMD ["node", "src/index.js"]
