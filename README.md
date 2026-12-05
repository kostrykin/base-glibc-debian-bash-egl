# base-glibc-debian-bash-egl

This repository provides a BioContainers base image that extends the [base-gl-debian-bash](https://github.com/bioconda/bioconda-containers/tree/main/images/base-glibc-debian-bash) base image by providing EGL support for offscreen rendering, including both software rendering and hardware-accelereated rendering.

## Building the Image

To build the Docker image locally:

```bash
docker build -t base-glibc-debian-bash-egl:latest .
```

## CI/CD

The repository includes a GitHub Actions workflow that automatically builds and tests the Docker image on:
- Push to `main` or `master` branches
- Pull requests to `main` or `master` branches
- Manual workflow dispatch

The CI workflow:

1. Builds the Docker image
2. Tests that an EGL context can be created
