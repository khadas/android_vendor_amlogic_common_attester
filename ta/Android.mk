LOCAL_PATH := $(call my-dir)
TA_UUID := 6c67ce8f-95c1-4826-b62e-1a857a1ced3d
TA_SUFFIX := .ta

ifneq ($(PLATFORM_TDK_VERSION), 24)
ifeq ($(BOARD_AML_SOC_TYPE),)
	LOCAL_TA := v3/signed/$(TA_UUID)$(TA_SUFFIX)
else
	LOCAL_TA := v3/dev/$(BOARD_AML_SOC_TYPE)/$(TA_UUID)$(TA_SUFFIX)
endif
else
	LOCAL_TA := v2/signed/$(TA_UUID)$(TA_SUFFIX)
endif

include $(CLEAR_VARS)
LOCAL_SRC_FILES := $(LOCAL_TA)
LOCAL_MODULE := $(TA_UUID)
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0 legacy_by_exception_only legacy_proprietary
LOCAL_LICENSE_CONDITIONS := by_exception_only notice restricted proprietary by_exception_only
LOCAL_MODULE_SUFFIX := $(TA_SUFFIX)
LOCAL_STRIP_MODULE := false
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_MODULE_PATH := $(TARGET_OUT_VENDOR)/lib/teetz
LOCAL_CHECK_ELF_FILES := false
include $(BUILD_PREBUILT)

include $(CLEAR_VARS)
LOCAL_MODULE := tee_attest_ta
LOCAL_LICENSE_KINDS := SPDX-license-identifier-Apache-2.0 legacy_by_exception_only legacy_proprietary
LOCAL_LICENSE_CONDITIONS := by_exception_only notice restricted proprietary by_exception_only
LOCAL_MODULE_TAGS := optional
LOCAL_MODULE_CLASS := SHARED_LIBRARIES
LOCAL_REQUIRED_MODULES := $(TA_UUID)
include $(BUILD_PHONY_PACKAGE)
