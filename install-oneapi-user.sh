#!/usr/bin/env bash
set -euo pipefail

# User-mode fallback for systems where sudo is unavailable.
# Installs Intel oneAPI into ~/intel/oneapi using Intel's official 2026.0.0
# offline installer.

cd /home/shahi/software/src

installer=intel-oneapi-toolkit-2026.0.0.198_offline.sh
url=https://registrationcenter-download.intel.com/akdlm/IRC_NAS/71180075-e4e3-4c6f-bbbb-19017ed0cf7d/"$installer"

if [ ! -f "$installer" ]; then
  wget "$url"
fi

sh "./$installer" -a --silent --eula accept

echo "Intel oneAPI user install complete. If installed under ~/intel/oneapi,"
echo "update /home/shahi/software/env/intel-oneapi.sh ONEAPI_ROOT if needed."
