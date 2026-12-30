FROM docker.io/library/rust:1.101-slim AS builder
WORKDIR /app
COPY Cargo.toml Cargo.lock rust-toolchain.toml ./
COPY src ./src
RUN cargo build --release --locked

FROM docker.io/library/debian:trixie-slim
COPY --from=builder /app/target/release/demo-policies-workflows /usr/local/bin/
USER nobody
CMD ["demo-policies-workflows"]
