# syntax=docker/dockerfile:1

# Build the application from source
FROM golang:1.26.5 AS builder

WORKDIR /app

COPY go.mod go.sum vendor ./

COPY . .

RUN CGO_ENABLED=0 go build -mod=vendor -o /bin/roger ./cmd/roger

FROM alpine:3.23.5

WORKDIR /

COPY --from=builder /bin/roger /bin/roger

EXPOSE 8080

USER nobody:nobody

ENTRYPOINT ["/bin/roger"]
