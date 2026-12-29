# Luode EQ 0.9.4 for MOD Dwarf, Duo X and Duo
LUODE_EQ_VERSION = 0.9.4
LUODE_EQ_SITE = https://github.com/awkinnunen/audio-plugins/releases/download/luode-eq-v$(LUODE_EQ_VERSION)
LUODE_EQ_SOURCE = Luode-EQ-$(LUODE_EQ_VERSION)-MOD-source.tar.gz
LUODE_EQ_LICENSE = GPL-2.0+
LUODE_EQ_LICENSE_FILES = COPYING
LUODE_EQ_BUNDLES = LuodeEQ.lv2

define LUODE_EQ_BUILD_CMDS
	cd $(@D) && $(TARGET_MAKE_ENV) $(TARGET_CC) $(TARGET_CFLAGS) -std=c11 -O3 -DMOD_ASYNC_SCOPE -pthread -fno-fast-math -fno-math-errno -ffp-contract=off -Iinclude -Isrc -fvisibility=hidden -fPIC -shared $(TARGET_LDFLAGS) -Wl,--no-undefined -o luode.so src/plugin.c -lm
endef

define LUODE_EQ_INSTALL_TARGET_CMDS
	$(INSTALL) -d $(TARGET_DIR)/usr/lib/lv2/LuodeEQ.lv2/modgui
	$(INSTALL) -m 0755 $(@D)/luode.so $(TARGET_DIR)/usr/lib/lv2/LuodeEQ.lv2/
	$(INSTALL) -m 0644 $(@D)/lv2/*.ttl $(@D)/lv2/LV2-NOTICE.txt $(@D)/CREDITS.md $(@D)/COPYING $(TARGET_DIR)/usr/lib/lv2/LuodeEQ.lv2/
	$(INSTALL) -m 0644 $(@D)/lv2/modgui/* $(TARGET_DIR)/usr/lib/lv2/LuodeEQ.lv2/modgui/
endef

$(eval $(generic-package))
