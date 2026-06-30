#!/usr/bin/env bash
set -euo pipefail

# Intel's documented APT repository method installs oneAPI under /opt/intel/oneapi.
# It requires sudo and internet access.

wget -O- https://apt.repos.intel.com/intel-gpg-keys/GPG-PUB-KEY-INTEL-SW-PRODUCTS.PUB \
  | gpg --dearmor \
  | sudo tee /usr/share/keyrings/oneapi-archive-keyring.gpg >/dev/null

echo "deb [signed-by=/usr/share/keyrings/oneapi-archive-keyring.gpg] https://apt.repos.intel.com/oneapi all main" \
  | sudo tee /etc/apt/sources.list.d/oneAPI.list >/dev/null

sudo apt update
sudo apt install -y intel-oneapi-toolkit intel-oneapi-hpc-toolkit

echo "Intel oneAPI installed. Load it with:"
echo "  source /home/shahi/software/env/intel-oneapi.sh"
