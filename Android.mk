ifeq (,$(filter $(TARGET_BOARD_PLATFORM),sm1))
include $(call all-subdir-makefiles)
endif
