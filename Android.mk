# SPDX-License-Identifier: GPL-2.0
# Android.mk for creek kernel (LineageOS-style)
# This repo is checked out at kernel/xiaomi/creek

ifeq ($(TARGET_DEVICE),creek)

# Kernel source directory
LOCAL_PATH := $(call my-dir)

# Include submodule/Android build files
include $(call all-subdir-makefiles)

endif
