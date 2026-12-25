# Overglint for MOD Dwarf, Duo X and Duo
OVERGLINT_VERSION = 18ef439477c0e2e283157a5a29aa342557cb1ad0
OVERGLINT_SITE = $(call github,awkinnunen,Overglint,$(OVERGLINT_VERSION))
OVERGLINT_LICENSE = GPL-3.0+
OVERGLINT_LICENSE_FILES = COPYING
OVERGLINT_BUNDLES = Overglint.lv2

# Match the published AArch64 render while preserving finite input checks.
define OVERGLINT_BUILD_CMDS
	cd $(@D) && $(TARGET_MAKE_ENV) $(TARGET_CC) $(TARGET_CFLAGS) -std=gnu11 -Iinclude -O3 -fno-fast-math -ffp-contract=fast -fno-math-errno -fPIC -fvisibility=hidden -shared $(TARGET_LDFLAGS) -Wl,--no-undefined -o overglint.so overglint.c -lm
	cd $(@D) && sed 's/lv2:minorVersion 4 ; lv2:microVersion 0/lv2:minorVersion 6 ; lv2:microVersion 4/' metadata/overglint.ttl > overglint.ttl && cat metadata/meter-ports.inc >> overglint.ttl
	cd $(@D) && sed '/modgui:monitoredOutputs/c\ ] .' metadata/modgui.ttl > modgui.ttl
endef

define OVERGLINT_INSTALL_TARGET_CMDS
	$(INSTALL) -d $(TARGET_DIR)/usr/lib/lv2/Overglint.lv2/modgui
	$(INSTALL) -m 0755 $(@D)/overglint.so $(TARGET_DIR)/usr/lib/lv2/Overglint.lv2/
	$(INSTALL) -m 0644 $(@D)/metadata/manifest.ttl $(@D)/modgui.ttl $(@D)/metadata/default.ttl $(@D)/overglint.ttl $(@D)/COPYING $(@D)/DISCLAIMER.txt $(@D)/THIRD-PARTY-NOTICES.txt $(TARGET_DIR)/usr/lib/lv2/Overglint.lv2/
	$(INSTALL) -m 0644 $(@D)/modgui/*.js $(@D)/modgui/*.html $(@D)/modgui/*.css $(@D)/modgui/screenshot.png $(@D)/modgui/thumbnail.png $(TARGET_DIR)/usr/lib/lv2/Overglint.lv2/modgui/
endef

$(eval $(generic-package))
