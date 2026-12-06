# Clean-Room BoardConfig.mk for Xiaomi Mi Pad 1 (mocha) - LineageOS 17.1
# Built strictly from official MIUI V9.2.4.0.KXFCNEK & MiCode mocha-kk-oss

DEVICE_PATH := device/xiaomi/mocha
BOARD_VENDOR := xiaomi

# Architecture: NVIDIA Tegra K1 (32-bit Cortex-A15)
TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := cortex-a15

TARGET_BOARD_PLATFORM := tegra
TARGET_NO_BOOTLOADER := true

# Kernel & Boot Image (verified from official MIUI V9.2.4.0.KXFCNEK boot.img)
BOARD_KERNEL_BASE := 0x10000000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x02000000
BOARD_SECOND_OFFSET := 0x00f00000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_MKBOOTIMG_ARGS := --kernel_offset 0x00008000 --ramdisk_offset 0x02000000 --second_offset 0x00f00000 --tags_offset 0x00000100 --dt out/target/product/mocha/obj/KERNEL_OBJ/arch/arm/boot/dts/tegra124-mocha.dtb
BOARD_KERNEL_CMDLINE := androidboot.hardware=mocha androidboot.boot_devices=sdhci-tegra.3 androidboot.selinux=permissive
BOARD_KERNEL_IMAGE_NAME := zImage
TARGET_KERNEL_ARCH := arm
TARGET_KERNEL_HEADER_ARCH := arm
TARGET_KERNEL_SOURCE := kernel/xiaomi/mocha
TARGET_KERNEL_CONFIG := lineageos_mocha_defconfig
TARGET_KERNEL_CLANG_COMPILE := false

# Partitions (Merged Dual-System layout: system + system1 = 1280 MiB)
BOARD_FLASH_BLOCK_SIZE := 131072
BOARD_BOOTIMAGE_PARTITION_SIZE := 20971520
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 20971520
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 1337458688
BOARD_CACHEIMAGE_PARTITION_SIZE := 402653184
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_USERIMAGES_USE_EXT4 := true
BOARD_BUILD_SYSTEM_ROOT_IMAGE := false
TARGET_COPY_OUT_VENDOR := system/vendor

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.mocha
TARGET_RECOVERY_PIXEL_FORMAT := "RGBA_8888"

# Graphics & Display (NVIDIA Kepler GK20A)
USE_OPENGL_RENDERER := true
NUM_FRAMEBUFFER_SURFACE_BUFFERS := 3
TARGET_USES_HWC2 := true
TARGET_RUNNING_WITHOUT_SYNC_FRAMEWORK := false

# Wi-Fi (Broadcom BCM4350C0)
BOARD_WPA_SUPPLICANT_DRIVER := NL80211
WPA_SUPPLICANT_VERSION := VER_0_8_X
BOARD_WPA_SUPPLICANT_PRIVATE_LIB := lib_driver_cmd_bcmdhd
BOARD_HOSTAPD_DRIVER := NL80211
BOARD_HOSTAPD_PRIVATE_LIB := lib_driver_cmd_bcmdhd
BOARD_WLAN_DEVICE := bcmdhd
WIFI_DRIVER_FW_PATH_PARAM := "/sys/module/bcmdhd/parameters/firmware_path"
WIFI_DRIVER_FW_PATH_STA := "/system/etc/firmware/fw_bcmdhd.bin"
WIFI_DRIVER_FW_PATH_AP := "/system/etc/firmware/fw_bcmdhd_apsta.bin"
WIFI_DRIVER_FW_PATH_P2P := "/system/etc/firmware/fw_bcmdhd_p2p.bin"
WIFI_DRIVER_NVRAM_PATH_PARAM := "/sys/module/bcmdhd/parameters/nvram_path"
WIFI_DRIVER_NVRAM_PATH := "/system/etc/firmware/nvram.txt"

# Bluetooth (Broadcom BCM4350C0 on /dev/ttyTHS2)
BOARD_HAVE_BLUETOOTH := true
BOARD_HAVE_BLUETOOTH_BCM := true
BOARD_BLUETOOTH_BDROID_BUILDCFG_INCLUDE_DIR := $(DEVICE_PATH)/bluetooth

# HIDL Manifest
DEVICE_MANIFEST_FILE := $(DEVICE_PATH)/manifest.xml

# Clean-Room LD Shims (zero binary modifications to stock MIUI blobs)
TARGET_LD_SHIM_LIBS := \
    /system/vendor/lib/libEGL_tegra_impl.so|libshim_mocha.so \
    /system/vendor/lib/libglcore.so|libshim_mocha.so \
    /system/vendor/lib/hw/gralloc.tegra.so|libshim_mocha.so \
    /system/vendor/lib/hw/hwcomposer.tegra.so|libshim_mocha.so \
    /system/vendor/lib/libnvgr.so|libshim_mocha.so \
    /system/vendor/lib/libnvomx.so|libshim_mocha.so \n    /system/vendor/lib/hw/camera.tegra.so|libshim_mocha.so

# Audio & Memory
USE_XML_AUDIO_POLICY_CONF := 1
MALLOC_SVELTE := true

# SEPolicy
BOARD_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
BOARD_PLAT_PRIVATE_SEPOLICY_DIR += $(DEVICE_PATH)/sepolicy/private

-include vendor/xiaomi/mocha/BoardConfigVendor.mk

# Legacy /persist symlink for KitKat blobs (sensors.mocha.so calibration data)
BOARD_ROOT_EXTRA_SYMLINKS += /mnt/vendor/persist:/persist
