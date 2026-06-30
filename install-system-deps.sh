#!/usr/bin/env bash
set -euo pipefail

sudo apt update
sudo apt install -y \
  build-essential \
  gcc \
  g++ \
  gfortran \
  gdb \
  git \
  make \
  cmake \
  ninja-build \
  pkg-config \
  autoconf \
  automake \
  libtool \
  m4 \
  bison \
  flex \
  wget \
  curl \
  ca-certificates \
  gnupg \
  unzip \
  tar \
  tcsh \
  xz-utils \
  zstd \
  python3-dev \
  python3-pip \
  python3-venv \
  python3-numpy \
  python3-scipy \
  python3-matplotlib \
  python3-setuptools \
  python3-wheel \
  openmpi-bin \
  libopenmpi-dev \
  libopenblas-dev \
  liblapack-dev \
  libscalapack-openmpi-dev \
  libfftw3-dev \
  libfftw3-mpi-dev \
  libhdf5-openmpi-dev \
  libxc-dev \
  libxml2-dev \
  libreadline-dev \
  zlib1g-dev \
  libbz2-dev \
  liblzma-dev \
  libssl-dev \
  libffi-dev \
  libx11-6 \
  libxext6 \
  libxrender1 \
  libxtst6 \
  libxi6 \
  libxft2 \
  libgl1 \
  libglu1-mesa \
  libgtk-3-0 \
  libqt6core6 \
  libqt6gui6 \
  libqt6widgets6

echo "System dependencies installed."
