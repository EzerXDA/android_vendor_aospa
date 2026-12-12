#
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#
# Unofficial PenguinOS port for the Motorola moto g200 5G / edge S30 (xpeng),
# based on the LineageOS xpeng + sm7325-common trees.
#

# Only build this product when it is the target product.
ifeq (aospa_xpeng,$(TARGET_PRODUCT))

# Inherit from the AOSP products the device needs.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from the device configuration.
$(call inherit-product, device/motorola/xpeng/device.mk)

# Inherit from the PenguinOS/AOSPA configuration.
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

TARGET_SUPPORTS_OMX_SERVICE := false

# Device identifiers.
PRODUCT_BRAND := motorola
PRODUCT_DEVICE := xpeng
PRODUCT_MANUFACTURER := motorola
PRODUCT_MODEL := moto g200 5G
PRODUCT_NAME := aospa_xpeng

# ART userfaultfd GC: the 5.4 kernel has CONFIG_USERFAULTFD=y and the MREMAP_DONTUNMAP
# backport. Set here because default_art_config.mk (via full_base_telephony) wins over
# values from the inherited device makefiles.
PRODUCT_ENABLE_UFFD_GC := true

# Kernel 5.4 is below the minimum for kernel FCM 7 (5.10). Skip only the OTA-time kernel
# requirement check; the HAL/framework VINTF checks still run.
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

PRODUCT_GMS_CLIENTID_BASE := android-motorola

# Boot animation resolution.
TARGET_BOOT_ANIMATION_RES := 1080

# Build fingerprint from the stock firmware (S1RXS32.50-13-25).
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="xpeng_g-user 12 S1RXS32.50-13-25 5fb68-c44485 release-keys" \
    BuildFingerprint=motorola/xpeng_g/xpeng:12/S1RXS32.50-13-25/5fb68-c44485:user/release-keys \
    DeviceProduct=xpeng_retail

endif
