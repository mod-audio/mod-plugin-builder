######################################
#
# hvcc-arcade
#
######################################

HVCC_ARCADE_VERSION = 3acb4d37e7789fe1ff0ceb267a7260dac9e9e2d5
HVCC_ARCADE_SITE = $(call github,mod-audio,hvcc-plugins,$(HVCC_ARCADE_VERSION))
HVCC_ARCADE_DEPENDENCIES = dpf hvcc
HVCC_ARCADE_BUNDLES = Arcade.lv2

HVCC_ARCADE_PLUGIN_DIR = $(@D)/plugins/BatteryNotIncluded-Arcade
HVCC_ARCADE_CUSTOM_TTL_DIR = $(@D)/custom-ttl/BatteryNotIncluded-Arcade

define HVCC_ARCADE_BUILD_CMDS
	# create dpf-based build project
	$(STAGING_DIR)/usr/bin/hvcc $(HVCC_ARCADE_PLUGIN_DIR)/plugin.pd -m $(HVCC_ARCADE_PLUGIN_DIR)/plugin.json -n "Arcade" -g dpf -o $(@D)/build

	# symlink dpf dep into build dir
	ln -sf $(STAGING_DIR)/usr/src/dpf $(@D)/build

	# build dpf project
	# the modgui comes from custom-ttl, so tell dpf not to generate one (it needs UI size macros an hvcc
	# plugin without a desktop UI does not define)
	$(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) CXXFLAGS="$(TARGET_CXXFLAGS) -DDISTRHO_PLUGIN_USES_CUSTOM_MODGUI=1" \
		$(MAKE) NOOPT=true -C $(@D)/build
endef

define HVCC_ARCADE_INSTALL_TARGET_CMDS
	# install built bundle
	cp -r $(@D)/build/bin/Arcade.lv2 $(TARGET_DIR)/usr/lib/lv2/

	# install custom ttl and modgui
	cp $(HVCC_ARCADE_CUSTOM_TTL_DIR)/*.ttl $(TARGET_DIR)/usr/lib/lv2/Arcade.lv2/
	cp -r $(HVCC_ARCADE_CUSTOM_TTL_DIR)/modgui $(TARGET_DIR)/usr/lib/lv2/Arcade.lv2/
endef

$(eval $(generic-package))
