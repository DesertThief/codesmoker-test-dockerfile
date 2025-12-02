# Build stage
FROM golang:1.22-alpine AS builder

WORKDIR /app

# Copy source code
COPY main.go .

# Build the application
RUN go build -o server main.go

# Runtime stage
FROM alpine:3.19

WORKDIR /app

# Copy binary from builder
COPY --from=builder /app/server .

# Expose port
EXPOSE 8080

# Run the application
CMD ["./server"]
