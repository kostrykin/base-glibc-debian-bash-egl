FROM quay.io/bioconda/base-glibc-debian-bash:latest

# Install additional apt packages (libegl1 dependencies that are missing in the base image)
RUN apt-get update && \
    apt-get install -y --no-install-recommends libegl1 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Add missing vendor file
WORKDIR /usr/share/glvnd/egl_vendor.d
ADD 10_nvidia.json .
RUN ldconfig
WORKDIR /
