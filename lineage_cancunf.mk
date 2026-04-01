#
# SPDX-FileCopyrightText: PixelOS
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
TARGET_SUPPORTS_OMX_SERVICE := false

# Inherit from device makefile.
$(call inherit-product, device/motorola/cancunf/device.mk)

# Inherit some common PixelOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)
TARGET_SCREEN_WIDTH := 1080

PRODUCT_NAME := lineage_cancunf
PRODUCT_DEVICE := cancunf
PRODUCT_MANUFACTURER := motorola
PRODUCT_BRAND := motorola
PRODUCT_MODEL := moto g54 5G

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceName=cancunf \
    BuildDesc="cancunf_g_sys-user 15 V1TDS35H.83-20-5-11 450c26-b11610 release-keys" \
    BuildFingerprint=motorola/cancunf_g_sys/cancunf:15/V1TDS35H.83-20-5-11/450c26-b11610:user/release-keys

# Define rear camera specs (multiple sensors supported)
AXION_CAMERA_REAR_INFO := 50,8  # Example: 50MP + 48MP

# Define front camera specs
AXION_CAMERA_FRONT_INFO := 16  # Example: 42MP

# Maintainer name (use "_" for spaces, e.g., "rmp_22" → "rmp 22" in UI)
AXION_MAINTAINER := Ayan

# Processor name (use "_" for spaces)
AXION_PROCESSOR := Dimensity_7020

TARGET_ENABLE_BLUR := true
TORCH_STR_SUPPORTED := true
TARGET_INCLUDE_AXFX := true
