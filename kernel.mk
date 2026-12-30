# SPDX-License-Identifier: GPL-2.0
# creek kernel integration - included by device/xiaomi/creek/BoardConfig.mk
# This file lives at kernel/xiaomi/creek/kernel.mk

ifeq ($(TARGET_DEVICE),creek)

# Kernel source path (this repo at kernel/xiaomi/creek)
KERNEL_SRC_DIR := $(LOCAL_PATH)

# Kernel image
BOARD_KERNEL_IMAGE_NAME := Image
TARGET_PREBUILT_KERNEL := $(KERNEL_SRC_DIR)/arch/arm64/boot/Image

# Device tree path: symlinked from arch/arm64/boot/dts/vendor/qcom
# The devicetrees repo (android_kernel_xiaomi_creek-devicetrees) is referenced
# as a sibling directory via gitlink/symlink.
KERNEL_DEVICETREE_DIR := $(KERNEL_SRC_DIR)/arch/arm64/boot/dts/vendor/qcom

# Kernel headers for HIDL
TARGET_KERNEL_HEADER_ARCH := arm64

# Modules root (sibling modules repo at kernel/xiaomi/creek-modules)
TARGET_KERNEL_EXT_MODULE_ROOT := kernel/xiaomi/creek-modules

# DTB/DTBO staging from devicetrees repo
BOARD_PREBUILT_DTBIMAGE_DIR := $(KERNEL_DEVICETREE_DIR)
BOARD_PREBUILT_DTBOIMAGE := $(KERNEL_DEVICETREE_DIR)/dtbo.img

# Kernel modules lists
TARGET_KERNEL_EXT_MODULES := \
    qcom/opensource/audio-kernel \
    qcom/opensource/camera-kernel \
    qcom/opensource/securemsm-kernel \
    qcom/opensource/graphics-kernel \
    qcom/opensource/bt-kernel \
    qcom/opensource/display-drivers/msm \
    qcom/opensource/dataipa/drivers/platform/msm \
    qcom/opensource/datarmnet/core \
    qcom/opensource/wlan/platform \
    qcom/opensource/wlan/qcacld-3.0

BOARD_VENDOR_KERNEL_MODULES_LOAD := modules.load.vendor_dlkm
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := modules.load.vendor_ramdisk

endif
