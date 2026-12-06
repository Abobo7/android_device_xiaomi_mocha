#!/usr/bin/env bash
set -euo pipefail

TOP="${1:-$(cd "$(dirname "${BASH_SOURCE[0]}")/../../../.." && pwd)}"
PATCH_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

apply_one() {
  local repo="$1"
  local patch="$PATCH_DIR/${2}.patch"
  echo "==> Applying ${2}.patch to ${repo}"
  git -C "$TOP/$repo" apply --check "$patch"
  git -C "$TOP/$repo" apply "$patch"
}

apply_one "art" "art"
apply_one "bionic" "bionic"
apply_one "frameworks/av" "frameworks_av"
apply_one "frameworks/base" "frameworks_base"
apply_one "frameworks/native" "frameworks_native"
apply_one "hardware/broadcom/wlan" "hardware_broadcom_wlan"
apply_one "hardware/interfaces" "hardware_interfaces"
apply_one "system/core" "system_core"
apply_one "system/netd" "system_netd"
apply_one "system/vold" "system_vold"

echo "All mocha clean-room platform patches applied successfully."
