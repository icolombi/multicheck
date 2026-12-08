FROM node:26-alpine AS builder

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
RUN npm run build

# nginx/, not nginxinc/: upstream moved the image and the old Docker Hub repository
# is frozen at 1.30.6, so it never receives the security fixes of later releases.
FROM nginx/nginx-unprivileged:1.30-alpine

# Pull Alpine security fixes that landed after the upstream image was built
# (e.g. brotli-libs/curl CVEs fixed in the 3.24 repos while the 1.30-alpine tag
# lagged for weeks). The base image runs as UID 101 and apk needs root, so we
# switch to root only for this step and drop back to the image's own user:
# the container must keep running unprivileged.
# APK_REFRESH changes on every CI run. Without it the step's cache key never
# changes while the base image digest is unchanged, so the CI layer cache replays
# the packages of the first build and new fixes never reach the image: 1.6.13
# shipped the libexpat of 1.6.12 this way. Local builds leave it at the default.
ARG APK_REFRESH=local
USER root
RUN apk upgrade --no-cache
USER 101

# Listen port and API upstream are configurable at runtime via envsubst
# (a feature of the official nginx templates). In Kubernetes /api is routed by
# the Gateway before reaching this container; proxy_pass is for docker-compose/standalone.
ENV NGINX_PORT=8080 \
    API_UPSTREAM=http://127.0.0.1:8080

COPY nginx/default.conf.template /etc/nginx/templates/default.conf.template
# Outside templates/ on purpose: it has no variables, and files there are rendered
# into conf.d/, where the http-level include would load bare add_header lines.
COPY nginx/security-headers.conf /etc/nginx/snippets/security-headers.conf
COPY --from=builder /app/build /usr/share/nginx/html

EXPOSE 8080
