# Helm Bass Synth Suite · JTBassMIDICVFast
JT_BASS_CV_VERSION = v1.2.1
JT_BASS_CV_SITE = $(call github,awkinnunen,Helm-Bass-Synth-Suite,$(JT_BASS_CV_VERSION))
JT_BASS_CV_LICENSE = GPL-3.0+
JT_BASS_CV_LICENSE_FILES = COPYING NOTICE.md
JT_BASS_CV_DEPENDENCIES = lv2
JT_BASS_CV_BUNDLES = JTBassMIDICVFast.lv2

define JT_BASS_CV_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(TARGET_CC) $(TARGET_CFLAGS) -std=c11 -DNDEBUG -O3 -ffp-contract=off -fno-fast-math -fPIC -shared -fvisibility=hidden $(TARGET_LDFLAGS) -Wl,--no-undefined $(@D)/jt/tracker.c -o $(@D)/jt/JTBassMIDICVFast.lv2/JTBassMIDI.so -lm
endef

define JT_BASS_CV_INSTALL_TARGET_CMDS
	$(INSTALL) -d $(TARGET_DIR)/usr/lib/lv2/JTBassMIDICVFast.lv2/modgui
	cp -R $(@D)/jt/JTBassMIDICVFast.lv2/. $(TARGET_DIR)/usr/lib/lv2/JTBassMIDICVFast.lv2/
	$(INSTALL) -m 0644 $(@D)/COPYING $(@D)/NOTICE.md $(TARGET_DIR)/usr/lib/lv2/JTBassMIDICVFast.lv2/
endef

$(eval $(generic-package))
