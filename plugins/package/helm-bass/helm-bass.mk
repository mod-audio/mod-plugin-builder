# Helm Bass Synth Suite · HelmBassLiveFast
HELM_BASS_VERSION = v1.0.0-ui.1
HELM_BASS_SITE = $(call github,awkinnunen,Helm-Bass-Synth-Suite,$(HELM_BASS_VERSION))
HELM_BASS_LICENSE = GPL-3.0+, CC-BY-4.0
HELM_BASS_LICENSE_FILES = COPYING NOTICE.md FACTORY.txt
HELM_BASS_DEPENDENCIES = lv2
HELM_BASS_BUNDLES = HelmBassLiveFast.lv2

define HELM_BASS_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -j$(PARALLEL_JOBS) -C $(@D)/helm/dwarf all BUILD=build/mod CXX="$(TARGET_CXX)" CXXFLAGS="$(TARGET_CXXFLAGS) -O3 -ffp-contract=off -flto=4 -fno-semantic-interposition" LDFLAGS="$(TARGET_LDFLAGS) -flto=4 -static-libstdc++ -static-libgcc"
endef

define HELM_BASS_INSTALL_TARGET_CMDS
	$(INSTALL) -d $(TARGET_DIR)/usr/lib/lv2/HelmBassLiveFast.lv2/modgui
	cp -R $(@D)/helm/dwarf/build/mod/HelmBassLive.lv2/. $(TARGET_DIR)/usr/lib/lv2/HelmBassLiveFast.lv2/
	$(INSTALL) -m 0644 $(@D)/helm/dwarf/metadata/FACTORY.txt $(@D)/helm/ui/modgui.ttl $(TARGET_DIR)/usr/lib/lv2/HelmBassLiveFast.lv2/
	cp -R $(@D)/helm/ui/generated/. $(TARGET_DIR)/usr/lib/lv2/HelmBassLiveFast.lv2/modgui/
	$(INSTALL) -m 0644 $(@D)/helm/ui/panel.css $(@D)/helm/ui/panel.js $(TARGET_DIR)/usr/lib/lv2/HelmBassLiveFast.lv2/modgui/
	printf '\n<urn:helm-bass:mod-dwarf:live-fast> rdfs:seeAlso <modgui.ttl> .\n' >> $(TARGET_DIR)/usr/lib/lv2/HelmBassLiveFast.lv2/manifest.ttl
	$(INSTALL) -m 0644 $(@D)/COPYING $(@D)/NOTICE.md $(TARGET_DIR)/usr/lib/lv2/HelmBassLiveFast.lv2/
endef

$(eval $(generic-package))
