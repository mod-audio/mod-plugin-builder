# Deusva for MOD Dwarf, Duo X and Duo
DEUSVA_VERSION = v1.1.0-ui.1
DEUSVA_SITE = $(call github,awkinnunen,Deusva,$(DEUSVA_VERSION))
DEUSVA_LICENSE = GPL-3.0+
DEUSVA_LICENSE_FILES = COPYING
DEUSVA_BUNDLES = Usva.lv2

define DEUSVA_BUILD_CMDS
	cd $(@D) && $(TARGET_MAKE_ENV) $(TARGET_CC) $(TARGET_CFLAGS) -std=gnu11 -Isrc -ffp-contract=fast -O3 -fno-fast-math -fno-math-errno -fPIC -fvisibility=hidden -shared $(TARGET_LDFLAGS) -Wl,--no-undefined -o usva.so src/usva.c -lm
endef

define DEUSVA_INSTALL_TARGET_CMDS
	$(INSTALL) -d $(TARGET_DIR)/usr/lib/lv2/Usva.lv2/modgui
	$(INSTALL) -m 0755 $(@D)/usva.so $(TARGET_DIR)/usr/lib/lv2/Usva.lv2/
	$(INSTALL) -m 0644 $(@D)/lv2/manifest.ttl $(@D)/lv2/modgui.ttl $(@D)/lv2/default.ttl $(@D)/lv2/usva.ttl $(@D)/COPYING $(@D)/DISCLAIMER.txt $(TARGET_DIR)/usr/lib/lv2/Usva.lv2/
	$(INSTALL) -m 0644 $(@D)/lv2/modgui/* $(TARGET_DIR)/usr/lib/lv2/Usva.lv2/modgui/
endef

$(eval $(generic-package))
