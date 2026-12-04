FROM node:24-bookworm AS frontend
WORKDIR /build
COPY package.json package-lock.json ./
RUN npm ci
COPY vite.config.ts tsconfig.json ./
COPY resources ./resources
COPY public ./public
RUN npm run build

FROM rust:1.99-bookworm AS backend
WORKDIR /build
RUN apt-get update && apt-get install -y --no-install-recommends cmake && rm -rf /var/lib/apt/lists/*
COPY Cargo.toml Cargo.lock build.rs ./
COPY src ./src
COPY database ./database
COPY resources/views ./resources/views
RUN cargo build --release --locked --bin laravel-rust-1

FROM debian:bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates libssl3 \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p storage/app storage/logs && chown -R nobody:nogroup storage
COPY --from=backend /build/target/release/laravel-rust-1 /usr/local/bin/app
COPY --from=frontend /build/public ./public
COPY resources/views ./resources/views
USER nobody
ENV SERVER_HOST=0.0.0.0 SERVER_PORT=8000
EXPOSE 8000
CMD ["app"]
