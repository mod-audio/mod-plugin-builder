######################################
#
# bolliedelayxt
#
# Bollie's own commit (branch develop) from MOD's fork, plus MOD's changes for the main store
# (branch joao/main-store of the fork): 01_main-store.patch has the port groups, presets, forum and
# manual links, the on/off switch drawing and the Feedback fix; modgui/ has the new pictures.
#
######################################

BOLLIEDELAYXT_VERSION = 49c488523c8fb71cb2222d41f9f66ee0cb6b6d82
BOLLIEDELAYXT_SITE = https://github.com/mod-audio/bolliedelayxt.lv2.git
BOLLIEDELAYXT_SITE_METHOD = git
BOLLIEDELAYXT_BUNDLES = bolliedelayxt.lv2

BOLLIEDELAYXT_TARGET_MAKE = $(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) $(MAKE) OPTIMIZATIONS="" PREFIX=/usr -C $(@D)

define BOLLIEDELAYXT_BUILD_CMDS
	$(BOLLIEDELAYXT_TARGET_MAKE)
endef

define BOLLIEDELAYXT_INSTALL_TARGET_CMDS
	$(BOLLIEDELAYXT_TARGET_MAKE) install DESTDIR=$(TARGET_DIR)
	cp $($(PKG)_PKGDIR)/modgui/*.png $(TARGET_DIR)/usr/lib/lv2/bolliedelayxt.lv2/modgui/
endef

$(eval $(generic-package))
