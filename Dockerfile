
# syntax=docker/dockerfile:1

# Stage 1: Build
FROM node:22-alpine AS builder

WORKDIR /app

COPY package.json package-lock.json ./

RUN --mount=type=cache,target=/root/.npm \
    npm ci

COPY src/ ./src/

RUN npm run build

# Stage 2: Production

FROM gcr.io/distroless/nodejs22-debian13:nonroot@sha256:df9874dc88ade797f8d64afe03815591fc71eb3d8d4a86bf2bda04275b21dab1 AS production

WORKDIR /app

ENV NODE_ENV=production

COPY --from=builder --chown=65532:65532 /app/dist/app.js ./app.js

USER 65532:65532

EXPOSE 3000

CMD ["app.js"]

# FROM node:22-alpine AS production

# WORKDIR /app

# ENV NODE_ENV=production

# COPY --from=builder --chown=node:node /app/dist/app.js ./app.js

# USER node

# EXPOSE 3000

# CMD ["node", "app.js"]

