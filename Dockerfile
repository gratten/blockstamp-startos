# Stage 1: Build the Go binary
FROM golang:1.22-alpine AS builder

# Set the working directory inside the container
WORKDIR /app

# Copy go.mod and go.sum files for dependency management
COPY /blockstamp/go.mod /blockstamp/go.sum ./

# Download dependencies
RUN go mod download

# Copy the source code
COPY ./blockstamp .

# Build the Go app (produces a binary named 'my-go-app')
RUN go build -o blockstamp

# Stage 2: Create a slim runtime image
FROM alpine:latest

# Set the working directory
WORKDIR /app

# Copy the binary from the builder stage
COPY --from=builder /app/blockstamp .

# Copy the .env file from the builder stage
COPY --from=builder /app/.env .

COPY --from=builder /app/index.html .

# Expose the port your app runs on (adjust if needed)
EXPOSE 8080

# Command to run the app
CMD ["./blockstamp"]