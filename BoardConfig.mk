#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/m12

## Inherit from the common Exynos 850 LOS 24.0 tree
include device/samsung/a12s-common/BoardConfigCommon.mk

## VINTF manifest (excludes TEE keymaster 4.0 HAL in favor of software KeyMint)
DEVICE_MANIFEST_FILE := $(DEVICE_PATH)/configs/vintf/manifest.xml

## Assert
TARGET_OTA_ASSERT_DEVICE := m12,m12s
TARGET_RELEASETOOLS_EXTENSIONS := $(DEVICE_PATH)/releasetools

## Display
TARGET_SCREEN_DENSITY := 300

## Kernel
TARGET_KERNEL_CONFIG := m12_defconfig

## DTBO
BOARD_DTBO_CFG := $(DEVICE_PATH)/configs/kernel/m12.cfg

## Partitions (Galaxy M12 / M12s)
BOARD_SUPER_PARTITION_SIZE := 6018826240
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_SIZE := 6017777664
BOARD_BOOTIMAGE_PARTITION_SIZE := 55574528

## Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop


## Graphics (pure gralloc4 + Vulkan HWUI proven on Exynos 850 Mali-G52)
TARGET_USES_VULKAN := true
BOARD_GRALLOC4_LEGACY_V3_HANDLE := false
$(call soong_config_set_bool,arm_gralloc,gralloc3_compat_handle,false)
