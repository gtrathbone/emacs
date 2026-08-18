# --- Stage 1: Build Environment ---
FROM ubuntu:24.04 AS builder

ENV DEBIAN_FRONTEND=noninteractive

# Install core build tools and Emacs dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    autoconf \
    make \
    cmake \
    texinfo \
    gnutls-bin \
    libgnutls28-dev \
    libncurses-dev \
    libxml2-dev \
    zlib1g-dev \
    libjansson-dev \
    libgccjit-13-dev \
    pkg-config \
    libtree-sitter-dev \
    libvterm-dev \
    libvterm0 \
    curl \
    git \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Set up environment variables for native compilation
ENV CC=gcc-13
ENV CXX=g++-13

# Download and extract Emacs 30.2 source code
WORKDIR /build
RUN git clone --depth 1 --branch emacs-31 https://github.com/emacs-mirror/emacs.git && \
    git clone https://github.com/akermu/emacs-libvterm.git 

# Configure, build, and install Emacs to a local directory
WORKDIR /build/emacs
RUN ./autogen.sh \
    && ./configure \
        --prefix=/usr/local \
        --with-native-compilation=aot \
        --with-tree-sitter \
        --with-json \
        --without-x \
        --without-sound \
    && make -j$(nproc) \
    && make install DESTDIR=/ghost

# WORKDIR /build
# RUN git clone https://github.com/akermu/emacs-libvterm.git 
WORKDIR /build/emacs-libvterm
RUN mkdir build && cd build && cmake .. && make

# --- Stage 2: Final Runtime Image ---
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

# Install minimal runtime libraries required by Emacs
RUN apt-get update && apt-get install -y --no-install-recommends \
    libgnutls28-dev \
    libncurses6 \
    libxml2 \
    libjansson4 \
    libgccjit-13-dev \
    libtree-sitter0 \
    libvterm0 \
    openjdk-21-jdk \
    maven \
    git \
    wget \
    curl \
    jq \
    unzip \
    tar \
    gzip \
    ncurses-bin \
    bash \
    graphviz \
    python3 \
    python3-pip \
    python-is-python3 \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Copy the built Emacs binary and libraries from the builder stage
COPY --from=builder /ghost /
COPY --from=builder /build/emacs-libvterm /root/emacs-libvterm

# Set the default command to open Emacs in terminal mode
ENTRYPOINT ["emacs"]
CMD ["-nw"]