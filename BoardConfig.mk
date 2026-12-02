#
# Copyright (C) 2020-2026 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

M12S_PATH := device/samsung/m12s

## Inherit shared A12s / Exynos 850 board configuration
include device/samsung/a12s/BoardConfig.mk

## Assert
TARGET_OTA_ASSERT_DEVICE := m12,m12s

## Kernel & DTBO
TARGET_KERNEL_CONFIG := exynos850-m12nsxx_defconfig
BOARD_DTBO_CFG := $(M12S_PATH)/configs/kernel/m12s.cfg

## Partitions (Galaxy M12 / M12s)
BOARD_SUPER_PARTITION_SIZE := 6018826240
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_SIZE := 6017777664
BOARD_BOOTIMAGE_PARTITION_SIZE := 55574528

## Properties (swap A12s 60Hz props for M12s 90Hz props cleanly)
TARGET_SYSTEM_PROP := $(filter-out device/samsung/a12s/system.prop,$(TARGET_SYSTEM_PROP)) $(M12S_PATH)/system.prop
TARGET_VENDOR_PROP := $(filter-out device/samsung/a12s/vendor_a12s.prop,$(TARGET_VENDOR_PROP)) $(M12S_PATH)/vendor.prop
