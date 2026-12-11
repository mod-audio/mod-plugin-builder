######################################
#
# jtbassmidi
#
# JTBassMIDI by Jonas Temple (jtemple0967 on the forum), bass-to-MIDI converter (companion to JTBassSynth)
# https://github.com/jtemple967/JTBassMIDI (built from the fork mod-audio/JTBassMIDI)
# 01_forum-link.patch: modgui:discussionURL (forum thread); drop it once jtemple967/JTBassMIDI has it
#
######################################

JTBASSMIDI_VERSION = c0b47b3f6890d9ab4b720f79aee4cccbd7feef17
JTBASSMIDI_SITE = https://github.com/mod-audio/JTBassMIDI.git
JTBASSMIDI_SITE_METHOD = git
JTBASSMIDI_DEPENDENCIES = lv2
JTBASSMIDI_BUNDLES = JTBassMIDI.lv2

JTBASSMIDI_TARGET_MAKE = $(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) $(MAKE) -C $(@D)

define JTBASSMIDI_BUILD_CMDS
	$(JTBASSMIDI_TARGET_MAKE)
endef

define JTBASSMIDI_INSTALL_TARGET_CMDS
	$(JTBASSMIDI_TARGET_MAKE) install INSTALL_DIR=$(TARGET_DIR)/usr/lib/lv2
endef

$(eval $(generic-package))
