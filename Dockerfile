# Gyro web image.
# NEXT_PUBLIC_* values are compiled into the client bundle, so they are build arguments.
# Defaults point at a local API. The release workflow passes the official service URLs.
# Runtime settings (API_BASE_URL, JWT_*, FRONTEND_*) come from the container environment.
# Base image from the ECR Docker Official Image mirror (works where Docker Hub is blocked).
ARG NODE_IMAGE=public.ecr.aws/docker/library/node:22.14-alpine
FROM ${NODE_IMAGE}

WORKDIR /app
RUN corepack enable
COPY package.json pnpm-lock.yaml .npmrc ./
RUN pnpm install --frozen-lockfile

COPY --chown=node:node . .
ARG NEXT_PUBLIC_API_BASE_URL=http://localhost:8080/api/v1
ARG NEXT_PUBLIC_APP_BASE_URL=http://localhost:3000
ARG NEXT_PUBLIC_MARKETING_BASE_URL=http://localhost:3000
ARG NEXT_PUBLIC_GYRO_DEBUG_LOGS=false
ARG NEXT_PUBLIC_UMAMI_SRC=
ARG NEXT_PUBLIC_UMAMI_WEBSITE_ID=
ENV NEXT_TELEMETRY_DISABLED=1 \
    NEXT_PUBLIC_API_BASE_URL=${NEXT_PUBLIC_API_BASE_URL} \
    NEXT_PUBLIC_APP_BASE_URL=${NEXT_PUBLIC_APP_BASE_URL} \
    NEXT_PUBLIC_MARKETING_BASE_URL=${NEXT_PUBLIC_MARKETING_BASE_URL} \
    NEXT_PUBLIC_GYRO_DEBUG_LOGS=${NEXT_PUBLIC_GYRO_DEBUG_LOGS} \
    NEXT_PUBLIC_UMAMI_SRC=${NEXT_PUBLIC_UMAMI_SRC} \
    NEXT_PUBLIC_UMAMI_WEBSITE_ID=${NEXT_PUBLIC_UMAMI_WEBSITE_ID} \
    API_BASE_URL=${NEXT_PUBLIC_API_BASE_URL}
RUN pnpm run build && rm -rf .next/cache
RUN chown -R node:node /app/.next

ENV NODE_ENV=production PORT=3000 HOSTNAME=0.0.0.0
USER node
EXPOSE 3000
CMD ["node", "node_modules/next/dist/bin/next", "start"]
