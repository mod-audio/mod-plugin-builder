######################################
#
# dm-timewarp
#
######################################

DM_TIMEWARP_VERSION = e83ed5fbae450ff0741a4f413ce0edd039d7c761
DM_TIMEWARP_SITE = https://github.com/mod-audio/dm-TimeWarp.git
DM_TIMEWARP_SITE_METHOD = git
DM_TIMEWARP_BUNDLES = dm-TimeWarp.lv2

define DM_TIMEWARP_BUILD_CMDS
	rm -f $(@D)/lv2/dm-TimeWarp.lv2/libdm_time_warp.so
	(cd $(@D)/lv2 && \
		~/.cargo/bin/cargo build $(MOD_PLUGIN_BUILDER_RUST_BUILD_FLAGS))
endef

define DM_TIMEWARP_INSTALL_TARGET_CMDS
	$(INSTALL) -d $(TARGET_DIR)/usr/lib/lv2
	cp -rv $(@D)/lv2/dm-TimeWarp.lv2 $(TARGET_DIR)/usr/lib/lv2/
	rm -f $(TARGET_DIR)/usr/lib/lv2/dm-TimeWarp.lv2/modgui/mod-manual.pdf
	$(INSTALL) -m 644 $(@D)/lv2/target/$(MOD_PLUGIN_BUILDER_RUST_TARGET)/release/libdm_time_warp.so $(TARGET_DIR)/usr/lib/lv2/dm-TimeWarp.lv2/
endef

$(eval $(generic-package))
