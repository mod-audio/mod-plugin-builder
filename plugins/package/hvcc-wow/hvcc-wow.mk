######################################
#
# hvcc-wow
#
######################################

HVCC_WOW_VERSION = c3fb0703ec9b75bf1c87f200aeb63ce6d7895d5e
HVCC_WOW_SITE = $(call github,mod-audio,hvcc-plugins,$(HVCC_WOW_VERSION))
HVCC_WOW_DEPENDENCIES = dpf hvcc
HVCC_WOW_BUNDLES = WOW.lv2

HVCC_WOW_PLUGIN_DIR = $(@D)/plugins/BatteryNotIncluded-WOW
HVCC_WOW_CUSTOM_TTL_DIR = $(@D)/custom-ttl/BatteryNotIncluded-WOW

define HVCC_WOW_BUILD_CMDS
	# create dpf-based build project
	$(STAGING_DIR)/usr/bin/hvcc $(HVCC_WOW_PLUGIN_DIR)/plugin.pd -m $(HVCC_WOW_PLUGIN_DIR)/plugin.json -n "WOW" -g dpf -o $(@D)/build

	# symlink dpf dep into build dir
	ln -sf $(STAGING_DIR)/usr/src/dpf $(@D)/build

	# build dpf project
	# the modgui comes from custom-ttl, so tell dpf not to generate one (it needs UI size macros an hvcc
	# plugin without a desktop UI does not define)
	$(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) CXXFLAGS="$(TARGET_CXXFLAGS) -DDISTRHO_PLUGIN_USES_CUSTOM_MODGUI=1" \
		$(MAKE) NOOPT=true -C $(@D)/build
endef

define HVCC_WOW_INSTALL_TARGET_CMDS
	# install built bundle
	cp -r $(@D)/build/bin/WOW.lv2 $(TARGET_DIR)/usr/lib/lv2/

	# install custom ttl and modgui
	cp $(HVCC_WOW_CUSTOM_TTL_DIR)/*.ttl $(TARGET_DIR)/usr/lib/lv2/WOW.lv2/
	cp -r $(HVCC_WOW_CUSTOM_TTL_DIR)/modgui $(TARGET_DIR)/usr/lib/lv2/WOW.lv2/
endef

$(eval $(generic-package))
