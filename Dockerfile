# =========================
# Builder Stage
# =========================
FROM golang:1.25 AS builder

WORKDIR /src

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN go mod vendor

RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 \
    go build -mod=vendor -ldflags "-s -w" \
    -o /out/muchtodo ./cmd/api

# =========================
# Runtime Stage
# =========================
FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -r -u 10001 app

WORKDIR /home/app

COPY --from=builder /out/muchtodo .
COPY wait-for-mongo.sh .

RUN chmod +x wait-for-mongo.sh && chown -R app:app /home/app

USER app

EXPOSE 8080

ENTRYPOINT ["./wait-for-mongo.sh", "./muchtodo"]
