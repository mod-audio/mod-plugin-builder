# Aallokko Dynamics Shaper 0.3.3 for MOD Dwarf, Duo X and Duo
AALLOKKO_VERSION = 0.3.3
AALLOKKO_SITE = https://github.com/awkinnunen/audio-plugins/releases/download/aallokko-v$(AALLOKKO_VERSION)
AALLOKKO_SOURCE = Aallokko-Dynamics-Shaper-$(AALLOKKO_VERSION)-MOD-source.tar.gz
AALLOKKO_LICENSE = GPL-2.0+
AALLOKKO_LICENSE_FILES = COPYING
AALLOKKO_BUNDLES = AallokkoDynamicsShaper.lv2

define AALLOKKO_BUILD_CMDS
	cd $(@D) && $(TARGET_MAKE_ENV) $(TARGET_CC) $(TARGET_CFLAGS) -std=c11 -O3 -DMOD_ASYNC_SCOPE -pthread -DAALLOKKO_TABLE_MATH -fno-fast-math -fno-math-errno -ffp-contract=off -Iinclude -Isrc -fvisibility=hidden -fPIC -shared $(TARGET_LDFLAGS) -Wl,--no-undefined -o aallokko.so src/plugin.c -lm
endef

define AALLOKKO_INSTALL_TARGET_CMDS
	$(INSTALL) -d $(TARGET_DIR)/usr/lib/lv2/AallokkoDynamicsShaper.lv2/modgui
	$(INSTALL) -m 0755 $(@D)/aallokko.so $(TARGET_DIR)/usr/lib/lv2/AallokkoDynamicsShaper.lv2/
	$(INSTALL) -m 0644 $(@D)/lv2/*.ttl $(@D)/LV2-NOTICE.txt $(@D)/CREDITS.md $(@D)/COPYING $(TARGET_DIR)/usr/lib/lv2/AallokkoDynamicsShaper.lv2/
	$(INSTALL) -m 0644 $(@D)/lv2/modgui/* $(TARGET_DIR)/usr/lib/lv2/AallokkoDynamicsShaper.lv2/modgui/
endef

$(eval $(generic-package))
