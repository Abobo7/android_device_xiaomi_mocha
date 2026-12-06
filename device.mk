# Clean-Room device.mk for Xiaomi Mi Pad 1 (mocha) - LineageOS 17.1

$(call inherit-product, vendor/xiaomi/mocha/mocha-vendor.mk)
$(call inherit-product, frameworks/native/build/tablet-10in-xhdpi-2048-dalvik-heap.mk)

DEVICE_PACKAGE_OVERLAYS += device/xiaomi/mocha/overlay

PRODUCT_AAPT_CONFIG := normal large xlarge hdpi xhdpi
PRODUCT_AAPT_PREF_CONFIG := xhdpi

# Permissions
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/tablet_core_hardware.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/tablet_core_hardware.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.wifi.direct.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.direct.xml \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.hardware.sensor.compass.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.compass.xml \
    frameworks/native/data/etc/android.hardware.sensor.gyroscope.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.gyroscope.xml \
    frameworks/native/data/etc/android.hardware.sensor.light.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.light.xml \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/native/data/etc/android.hardware.usb.accessory.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.accessory.xml \
    frameworks/native/data/etc/android.hardware.usb.host.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.usb.host.xml \
    frameworks/native/data/etc/android.hardware.opengles.aep.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.opengles.aep.xml

# EGL, Bluetooth, Audio, Media, Keylayout configs
PRODUCT_COPY_FILES += \
    device/xiaomi/mocha/egl/egl.cfg:$(TARGET_COPY_OUT_VENDOR)/lib/egl/egl.cfg \
    device/xiaomi/mocha/bluetooth/bt_vendor.conf:$(TARGET_COPY_OUT_VENDOR)/etc/bluetooth/bt_vendor.conf \
    device/xiaomi/mocha/bluetooth/bt_vendor.conf:system/etc/bluetooth/bt_vendor.conf \
    device/xiaomi/mocha/audio/audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_configuration.xml \
    device/xiaomi/mocha/audio/audio_effects.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.xml \
    frameworks/av/services/audiopolicy/config/a2dp_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/a2dp_audio_policy_configuration.xml \
    frameworks/av/services/audiopolicy/config/r_submix_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/r_submix_audio_policy_configuration.xml \
    frameworks/av/services/audiopolicy/config/usb_audio_policy_configuration.xml:$(TARGET_COPY_OUT_VENDOR)/etc/usb_audio_policy_configuration.xml \
    frameworks/av/services/audiopolicy/config/default_volume_tables.xml:$(TARGET_COPY_OUT_VENDOR)/etc/default_volume_tables.xml \
    frameworks/av/services/audiopolicy/config/audio_policy_volumes.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_policy_volumes.xml \
    device/xiaomi/mocha/media/media_codecs.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_audio.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_audio.xml \
    frameworks/av/media/libstagefright/data/media_codecs_google_video.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_codecs_google_video.xml \
    device/xiaomi/mocha/keylayout/gpio-keys.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/gpio-keys.kl \
    device/xiaomi/mocha/keylayout/tegra-kbc.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/tegra-kbc.kl \
    device/xiaomi/mocha/keylayout/tegra-rt5671_headphone_detect.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/tegra-rt5671_headphone_detect.kl

# Rootdir
PRODUCT_PACKAGES += \
    fstab.mocha \
    init.mocha.rc \
    ueventd.mocha.rc

# HIDL Services
PRODUCT_PACKAGES += \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.allocator@2.0-service \
    android.hardware.graphics.mapper@2.0-impl-2.1 \
    android.hardware.graphics.composer@2.1-impl \
    android.hardware.graphics.composer@2.1-service \
    android.hardware.audio@2.0-impl \
    android.hardware.audio@2.0-service \
    android.hardware.audio.effect@2.0-impl \
    android.hardware.sensors@1.0-impl \
    android.hardware.sensors@1.0-service \
    android.hardware.light@2.0-impl \
    android.hardware.light@2.0-service \
    android.hardware.vibrator@1.0-impl \n    android.hardware.vibrator@1.0-service \n    vibrator.default \n    android.hardware.power@1.0-impl \
    android.hardware.power@1.0-service \
    android.hardware.health@2.0-impl \
    android.hardware.health@2.0-service \
    android.hardware.keymaster@3.0-impl \
    android.hardware.keymaster@3.0-service \
    android.hardware.configstore@1.1-service \
    android.hardware.media.omx@1.0-service \
    android.hardware.wifi@1.0-service \
    android.hardware.bluetooth@1.0-impl \
    android.hardware.bluetooth@1.0-service \n    libbt-vendor

# Audio, Wi-Fi, Shims
PRODUCT_PACKAGES += \
    audio.primary.tegra \
    audio.a2dp.default \
    audio.usb.default \
    audio.r_submix.default \
    libtinyalsa \
    libaudioutils \
    hostapd \
    wificond \
    wpa_supplicant \
    wpa_supplicant.conf \
    libshim_mocha

# Legacy android_usb gadget (Linux 3.10)
PRODUCT_DEFAULT_PROPERTY_OVERRIDES +=     sys.usb.configfs=0     ro.adb.nonblocking_ffs=false     sys.usb.ffs.aio_compat=1     persist.sys.usb.config=adb

# First-Stage Ramdisk fstab
PRODUCT_COPY_FILES += device/xiaomi/mocha/rootdir/etc/fstab.mocha:$(TARGET_COPY_OUT_RAMDISK)/fstab.mocha

PRODUCT_PACKAGES += libnvcpl

# Official stock MIUI TFA9890 smart amplifier firmware
PRODUCT_COPY_FILES += \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890.config:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890.config \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890.config:system/etc/firmware/tfa9890.config \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_boot.patch:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_boot.patch \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_boot.patch:system/etc/firmware/tfa9890_boot.patch \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_left.speaker:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_left.speaker \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_left.speaker:system/etc/firmware/tfa9890_left.speaker \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_left_music.eq:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_left_music.eq \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_left_music.eq:system/etc/firmware/tfa9890_left_music.eq \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_left_music.preset:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_left_music.preset \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_left_music.preset:system/etc/firmware/tfa9890_left_music.preset \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_left_voice.eq:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_left_voice.eq \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_left_voice.eq:system/etc/firmware/tfa9890_left_voice.eq \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_left_voice.preset:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_left_voice.preset \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_left_voice.preset:system/etc/firmware/tfa9890_left_voice.preset \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_right.speaker:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_right.speaker \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_right.speaker:system/etc/firmware/tfa9890_right.speaker \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_right_music.eq:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_right_music.eq \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_right_music.eq:system/etc/firmware/tfa9890_right_music.eq \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_right_music.preset:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_right_music.preset \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_right_music.preset:system/etc/firmware/tfa9890_right_music.preset \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_right_voice.eq:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_right_voice.eq \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_right_voice.eq:system/etc/firmware/tfa9890_right_voice.eq \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_right_voice.preset:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_right_voice.preset \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_right_voice.preset:system/etc/firmware/tfa9890_right_voice.preset \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_rom.patch:$(TARGET_COPY_OUT_VENDOR)/firmware/tfa9890_rom.patch \
    vendor/xiaomi/mocha/proprietary/firmware/tfa9890_rom.patch:system/etc/firmware/tfa9890_rom.patch

# Camera HAL (HIDL 2.4 wrapping official stock MIUI camera.tegra.so)
PRODUCT_PACKAGES += \
    android.hardware.camera.provider@2.4-service \
    android.hardware.camera.provider@2.4-impl \
    camera.device@1.0-impl \
    camera.device@3.2-impl \
    libpowerservice_client \
    libbeautify

# Official stock media_profiles.xml for CamcorderProfile / Camera2 video qualities
PRODUCT_COPY_FILES +=     device/xiaomi/mocha/configs/media_profiles_V1_0.xml:$(TARGET_COPY_OUT_VENDOR)/etc/media_profiles_V1_0.xml     device/xiaomi/mocha/configs/media_profiles_V1_0.xml:system/etc/media_profiles.xml     device/xiaomi/mocha/configs/wpa_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant_overlay.conf     device/xiaomi/mocha/keylayout/atmel-maxtouch.kl:$(TARGET_COPY_OUT_VENDOR)/usr/keylayout/atmel-maxtouch.kl
