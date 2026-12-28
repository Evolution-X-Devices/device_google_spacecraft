#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: The Calyx Institute
# SPDX-License-Identifier: Apache-2.0
#

# Debug builds
ifneq ($(TARGET_BUILD_VARIANT),user)
WITH_ADB_INSECURE := true
endif

# Preloaded classes. This must come before vendor/lineage to take precedence
PRODUCT_COPY_FILES += \
    frameworks/base/config/preloaded-classes:$(TARGET_COPY_OUT_SYSTEM)/etc/preloaded-classes

# Inherit some common stuff
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Inherit device configuration
DEVICE_CODENAME := grizzly
DEVICE_PATH := device/google/spacecraft
VENDOR_PATH := vendor/google/grizzly
$(call inherit-product, $(DEVICE_PATH)/aosp_$(DEVICE_CODENAME).mk)

# Inherit some common Evolution X stuff
$(call inherit-product, device/google/malibu/evolution_common.mk)

# Device identifier. This must come after all inclusions
PRODUCT_NAME := lineage_$(DEVICE_CODENAME)
PRODUCT_SYSTEM_BRAND := google
PRODUCT_SYSTEM_MANUFACTURER := Google
PRODUCT_SYSTEM_NAME := generic_system_google

# Boot animation
TARGET_SCREEN_HEIGHT := 2856
TARGET_SCREEN_WIDTH := 1280

STOCK_BUILD_ID := CP4A.261205.008.B2
STOCK_BUILD_NUMBER := 16937301
ifeq ($(STOCK_BUILD_NUMBER),STOCK_INCREMENTAL)
$(warning lineage_grizzly.mk: STOCK_BUILD_NUMBER is not set, run extract-stock-kernel.py --update-fingerprint)
endif

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="grizzly-user 17 $(STOCK_BUILD_ID) $(STOCK_BUILD_NUMBER) release-keys" \
    BuildSystemDesc="generic_system_google-user 17 $(STOCK_BUILD_ID) $(STOCK_BUILD_NUMBER) release-keys" \
    BuildFingerprint=google/grizzly/grizzly:17/$(STOCK_BUILD_ID)/$(STOCK_BUILD_NUMBER):user/release-keys \
    BuildSystemFingerprint=google/generic_system_google/generic:17/$(STOCK_BUILD_ID)/$(STOCK_BUILD_NUMBER):user/release-keys \
    DeviceProduct=$(DEVICE_CODENAME)

$(call inherit-product, $(VENDOR_PATH)/$(DEVICE_CODENAME)-vendor.mk)
