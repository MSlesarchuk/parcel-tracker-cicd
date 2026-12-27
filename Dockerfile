# Этап 1. Сборка приложения
FROM golang:1.22 AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN CGO_ENABLED=0 GOOS=linux go build -o my_app .

# Этап 2. Запуск приложения
FROM alpine:3.21

WORKDIR /app

COPY --from=builder /app/my_app .
COPY --from=builder /app/tracker.db .

CMD ["/app/my_app"]