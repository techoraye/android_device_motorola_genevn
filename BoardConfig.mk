# ============================================================
# BoardConfig for Motorola genevn (Parrot platform, UNISOC)
# Android 16 / API 34
# ============================================================

# ------------------------------------------------------------
# CPU Architectures
# ------------------------------------------------------------
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-2a
TARGET_CPU_VARIANT := cortex-a75

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-2a
TARGET_2ND_CPU_VARIANT := cortex-a55

# ABI
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi

# ------------------------------------------------------------
# Platform (UNISOC Parrot)
# ------------------------------------------------------------
TARGET_BOARD_PLATFORM := ums9230_2h10
TARGET_BOOTLOADER_BOARD_NAME := parrot

# ------------------------------------------------------------
# Kernel configuration
# ------------------------------------------------------------
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_SOURCE := kernel/motorola/genevn
TARGET_KERNEL_CONFIG := genevn_defconfig
BOARD_BOOT_HEADER_VERSION := 4

# ------------------------------------------------------------
# Partition configuration
# ------------------------------------------------------------
BOARD_FLASH_BLOCK_SIZE := 4096

BOARD_BOOTIMAGE_PARTITION_SIZE := 0x04000000
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 0x04000000
BOARD_DTBOIMG_PARTITION_SIZE := 0x00800000

BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4

# Dynamic partitions
BOARD_SUPER_PARTITION_GROUPS := genevn_dynamic_partitions
BOARD_GENEvn_DYNAMIC_PARTITIONS_PARTITION_LIST := system vendor product
BOARD_SUPER_PARTITION_SIZE := 6442450944

# Output mount paths
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_PRODUCT := product
TARGET_COPY_OUT_VENDOR_DLKM := vendor_dlkm

# Vendor DLKM
BOARD_USES_VENDOR_DLKMIMAGE := true
BOARD_VENDOR_DLKMIMAGE_FILE_SYSTEM_TYPE := ext4

# A/B OTA
AB_OTA_UPDATER := true
BOARD_SUPPORTS_AB := true

# Allow missing while bringing device up
ALLOW_MISSING_DEPENDENCIES := true
TARGET_KERNEL_PLATFORM_TARGET := ums9230
TARGET_KERNEL_PLATFORM_TARGET := ums9230
KERNEL_BUILD_OUT_PREFIX := out/kernel/

include device/motorola/genevn/BoardConfigVendor.mk

include device/motorola/genevn/BoardConfigVendor.mk
