# Use the official Golang image as a base image
FROM golang:1.20

# Set the authors
LABEL Authors="alimahdi"
LABEL Authors="zahnaser"

WORKDIR /ascii-art-web-dockerize

COPY . .

EXPOSE 8080

CMD ["go", "run", "main.go"]
