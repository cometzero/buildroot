################################################################################
#
# npu-v01-app
#
################################################################################

NPU_V01_APP_VERSION = 0.1
NPU_V01_APP_SITE = $(TOPDIR)/../npu_apps
NPU_V01_APP_SITE_METHOD = local
NPU_V01_APP_LICENSE = MIT
NPU_V01_APP_LICENSE_FILES = LICENSE

define NPU_V01_APP_BUILD_CMDS
	$(INSTALL) -D -m 0644 \
		$(TOPDIR)/../linux/include/uapi/drm/npu_v01_accel.h \
		$(@D)/include/drm/npu_v01_accel.h
	$(TARGET_CC) $(TARGET_CPPFLAGS) $(TARGET_CFLAGS) \
		-I$(@D)/include -I$(STAGING_DIR)/usr/include/drm \
		-Wall -Wextra -Werror -std=c11 -static \
		-o $(@D)/npu_v01_gemm $(@D)/npu_v01_gemm.c \
		$(TARGET_LDFLAGS)
endef

define NPU_V01_APP_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/npu_v01_gemm \
		$(TARGET_DIR)/usr/bin/npu_v01_gemm
endef

$(eval $(generic-package))
