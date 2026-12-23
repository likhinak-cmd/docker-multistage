# Multistage dockerfile example for python app

This repository for multistage Dockerfile to build and create container. Multistage builds are used to optimize the final Docker image size and improve security.

# Dockerfile Explanation
 The multistage Dockerfile consists of two build stages, each optimized for a specific purpose.

## Stage 1: Build the Python Application
- Use a Python base image to build the Flask backend.
- Copy the backend source code and install dependencies.
- Build the Flask application.

## Stage 2: Final Image
- Use a minimal Python base image for the final image.
- Copy the built backend from Stage 1.
- Expose the necessary port and start the Flask application.
