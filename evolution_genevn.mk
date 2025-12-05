# Required Evolution-X product file

# Base configurations (Android 16 / API 34 compatible)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/generic_system.mk)

# Device-specific configuration
$(call inherit-product, device/motorola/genevn/device.mk)

# Device identity
PRODUCT_DEVICE := genevn
PRODUCT_NAME := evolution_genevn
PRODUCT_BRAND := motorola
PRODUCT_MODEL := moto genevn
PRODUCT_MANUFACTURER := motorola

# Shipping API level (Android 16 = API 34)
PRODUCT_SHIPPING_API_LEVEL := 34
PRODUCT_FIRST_API_LEVEL := 34

