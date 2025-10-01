# Start from Go base image
FROM golang:1.22-alpine AS build

# Set working dir inside container
WORKDIR /app

# Copy source code
COPY . .

# Build binary
RUN go build -o app .

# Runtime stage
FROM alpine:latest
WORKDIR /app

# Copy compiled binary from builder
COPY --from=build /app/app .

# Expose port
EXPOSE 8081

# Start app
CMD ["./app"]
