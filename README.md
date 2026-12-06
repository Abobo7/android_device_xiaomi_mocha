# Xiaomi Mi Pad 1 (`mocha`) — Clean-Room LineageOS 17.1 (Android 10)

Clean-room Android 10 (LineageOS 17.1) bringup for Xiaomi Mi Pad 1 (`mocha`, NVIDIA Tegra K1 T124, Cortex-A15 32-bit ARM), built strictly from:
- Official stock MIUI `V9.2.4.0.KXFCNEK` (Android 4.4.4 KitKat) proprietary blobs (zero binary edits)
- Official Xiaomi kernel source (`MiCode/Xiaomi_Kernel_OpenSource`, branch `mocha-kk-oss`, Linux 3.10.24)
- Official upstream AOSP / LineageOS 17.1 / Mainline Linux Zstandard (`zstd`) sources
- Clean-room shims and minimal platform patches under `patches/`

## Key Highlights
- Graphics (Tegra K1 EGL/GLES + HWC2-on-1), Audio (Tegra30 I2S), Wi-Fi (`bcmdhd` with WoWLAN `wowlan_triggers=any` for LP0 suspend retention), Bluetooth, Camera (HAL3/2.4 + clean `/data/media/0` vold permissions), Sensors, and TI DRV2604 LRA Vibrator HAL with capacitive key haptics (`APP_SWITCH` / `HOME` / `BACK`)
- Mainline Linux Zstandard (`zstd` level 1) ported to Linux 3.10 ZRAM (1 GB swap, atomic-safe `down_write_trylock` in `zram_slot_free_notify`)
- SELinux policy & binder/memfd/PRCTL Android 10 kernel backports

## Usage
```bash
# Apply platform patches from the LineageOS 17.1 root
./device/xiaomi/mocha/patches/apply-patches.sh

# Build
source build/envsetup.sh
breakfast mocha
m -j$(nproc) bootimage recoveryimage bacon
```
