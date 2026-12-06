LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),mocha)
include $(call all-subdir-makefiles,$(LOCAL_PATH))
endif
