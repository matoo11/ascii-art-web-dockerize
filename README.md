# ascii-art-web-dockerize

Welcome to the ascii-art-web-dockerize project! This project demonstrates how to create a web server using Go, containerize it with Docker, and manage Docker objects efficiently. Follow this guide to understand, build, and run the application.

## Objectives

- **Create a Go-based web server** that serves HTTP requests.
- **Containerize the application** using Docker.
- **Manage Docker objects** by applying metadata, handling unused objects, and following good practices for Dockerfiles.

## Project Structure

- `Dockerfile`: Defines the Docker image for the Go web server.
- `main.go`: Source code for the web server written in Go.
- `README.md`: This file.
- `asciiart` : Folder that has all the functions.
- `style` : Folder that has all the styling files (CSS and images).
- `templates` : Folder that has all the HTML files.
- `Fonts` : Folder that has will the fontes requried.

## Prerequisites

1. **Go**: Install Go from the [official Go website](https://golang.org/dl/).
2. **Docker**: Install Docker from the [official Docker website](https://www.docker.com/get-started).

## Getting Started

Follow these steps to build and run the Dockerized Go web server:

### 1. Clone the Repository

If you're using a version control system, clone the repository containing the project files:

```bash
git clone https://learn.reboot01.com/git/alimahdi/ascii-art-web-dockerize.git
cd ascii-art-web-dockerize
```

### 2. Build the Docker Image

Create a Docker image from the Dockerfile:

```bash
docker image build -f Dockerfile -t \<name_of_the_image\> .
```

The following command to check the images created:
```bash 
docker images
```

### 3. Run the Docker Container

Start a container from the image:

```bash
docker container run -p \<port_you_what_to_run\> --detach --name \<name_of_the_container\> \<name_of_the_image\>
```

### 4. Verify the Docker Container

Check if the container is running:

```bash
docker ps -a
```

### 5. Access the Container

To enter the container’s shell, use:

```bash
docker exec -it <container_name> /bin/bash
```

### 6. List Files in the Container

Once inside the container, list files to verify:

```bash
ls -l
```

## Dockerfile Best Practices

- **Use Minimal Base Images**: Start with a minimal base image to reduce the final image size.
- **Combine Commands**: Merge commands where possible to minimize the number of layers.
- **Leverage Caching**: Order commands to maximize Docker cache efficiency and reduce build times.

## Cleanup Unused Docker Objects

To remove unused Docker images, containers, and networks, use:

```bash
docker system prune
```

*Note:* This command will delete all stopped containers, unused networks, and dangling images.

## Learning Outcomes

This project helps you gain experience in:

- Building and running web servers in Go.
- Using Docker to containerize applications.
- Managing Docker images and containers.
- Understanding basic web concepts such as HTTP and HTML.

