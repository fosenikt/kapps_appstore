# mainline: the stable image was behind on nginx security fixes (25.12.2026).
FROM nginxinc/nginx-unprivileged:mainline-alpine-slim
# Alpine fixes the base image has not been rebuilt with yet.
USER root
RUN apk upgrade --no-cache
USER 101
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY index.html /usr/share/nginx/html/index.html
