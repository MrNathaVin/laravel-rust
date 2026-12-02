FROM node:24-bookworm AS frontend
WORKDIR /src
COPY hello-world/package.json hello-world/package-lock.json ./
RUN npm ci
COPY hello-world/vite.config.ts hello-world/tsconfig.json ./
COPY hello-world/public ./public
COPY hello-world/resources ./resources
RUN npm run build

FROM rust:1-bookworm AS build
WORKDIR /src
COPY hello-world/Cargo.toml hello-world/Cargo.lock hello-world/build.rs ./
COPY hello-world/src ./src
COPY hello-world/database ./database
RUN CARGO_HTTP_MULTIPLEXING=false cargo \
    --config "source.crates-io.replace-with='rsproxy'" \
    --config "source.rsproxy.registry='sparse+https://rsproxy.cn/index/'" \
    build --locked --release

FROM buildpack-deps:bookworm-curl
WORKDIR /app
COPY --from=build /src/target/release/hello-world /usr/local/bin/app
COPY --from=frontend /src/public ./public
COPY hello-world/resources/views ./resources/views
RUN mkdir -p storage/app storage/logs && chown -R nobody:nogroup storage
USER nobody
ENV SERVER_HOST=0.0.0.0 SERVER_PORT=8000 SESSION_DRIVER=memory CACHE_STORE=memory
EXPOSE 8000
CMD ["sh", "-ec", "export APP_KEY=\"${APP_KEY:-base64:$(head -c 32 /dev/urandom | base64)}\"; exec app"]
