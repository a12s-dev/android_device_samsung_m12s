#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/m12

PRODUCT_SOONG_NAMESPACES += $(DEVICE_PATH)

# Device-specific init scripts, audio mixer, and NFC configs (must precede
# a12s-common inherit so first PRODUCT_COPY_FILES entry wins).
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/init/cass.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/cass.rc \
    $(DEVICE_PATH)/configs/init/init.m12.keymaster.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.m12.keymaster.rc \
    $(DEVICE_PATH)/configs/init/teegris.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/teegris.rc \
    $(DEVICE_PATH)/configs/init/teegris_v4.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/teegris_v4.rc \
    $(DEVICE_PATH)/configs/init/vaultkeeper_common.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/vaultkeeper_common.rc \
    $(DEVICE_PATH)/configs/audio/mixer_paths.xml:$(TARGET_COPY_OUT_VENDOR)/etc/mixer_paths.xml \
    $(DEVICE_PATH)/configs/nfc/libnfc-sec-vendor.conf:$(TARGET_COPY_OUT_VENDOR)/etc/libnfc-sec-vendor.conf

# KeyMint software service (hardware TEE keymaster 4.0 is disabled on Exynos 850 LOS 24)
PRODUCT_PACKAGES += android.hardware.security.keymint-service

# Inherit from the m12-common vendor blobs (must precede the a12s-common
# inherit so m12-specific PRODUCT_COPY_FILES entries win over the generic ones)
$(call inherit-product, vendor/samsung/m12-common/m12-common-vendor.mk)

# Inherit from the common Exynos 850 LOS 24.0 tree
$(call inherit-product, device/samsung/a12s-common/common.mk)

# Setup dalvik vm configs
$(call inherit-product, frameworks/native/build/phone-xhdpi-4096-dalvik-heap.mk)

# Graphics
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xhdpi
PRODUCT_AAPT_PREBUILT_DPI := xxhdpi xhdpi hdpi

# Device-specific init rc
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/configs/init/init.m12.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.m12.rc

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(DEVICE_PATH)/overlay

PRODUCT_PACKAGES += \
    FrameworksResM127G \
    WifiResM12 \
    SamsungParts

# Consistent release signing keys (stored under vendor/lineage-priv/keys)
PRODUCT_DEFAULT_DEV_CERTIFICATE := vendor/lineage-priv/keys/releasekey
PRODUCT_EXTRA_RECOVERY_KEYS := vendor/lineage-priv/keys/releasekey
PRODUCT_MAINLINE_SEPOLICY_DEV_CERTIFICATES := vendor/lineage-priv/keys
PRODUCT_MAINLINE_BLUETOOTH_SEPOLICY_DEV_CERTIFICATES := vendor/lineage-priv/keys
PRODUCT_OTACERT := vendor/lineage-priv/keys/releasekey.x509.pem
