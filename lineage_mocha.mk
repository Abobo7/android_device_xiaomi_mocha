$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)
$(call inherit-product, device/xiaomi/mocha/device.mk)

PRODUCT_NAME := lineage_mocha
PRODUCT_DEVICE := mocha
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := MI PAD
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_CHARACTERISTICS := tablet

TARGET_SCREEN_WIDTH := 1536
TARGET_SCREEN_HEIGHT := 2048
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="mocha-user 4.4.4 KTU84P V9.2.4.0.KXFCNEK release-keys"

BUILD_FINGERPRINT := Xiaomi/mocha/mocha:4.4.4/KTU84P/V9.2.4.0.KXFCNEK:user/release-keys
