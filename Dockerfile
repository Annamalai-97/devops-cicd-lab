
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

FROM gcr.io/distroless/nodejs22-debian12:nonroot@sha256:13593b7570658e8477de39e2f4a1dd25db2f836d68a0ba771251572d23bb4f8e AS production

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

