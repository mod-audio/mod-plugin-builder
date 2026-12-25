# Double Tracker for MOD Dwarf, Duo X and Duo
DOUBLE_TRACKER_VERSION = c55485a5cea24d3a94af517c0d8eda89bea675f5
DOUBLE_TRACKER_SITE = $(call github,awkinnunen,Double-Tracker,$(DOUBLE_TRACKER_VERSION))
DOUBLE_TRACKER_LICENSE = GPL-3.0, ISC
DOUBLE_TRACKER_LICENSE_FILES = COPYING NOTICES.md dwarf/include/LV2-header-notice.txt
DOUBLE_TRACKER_BUNDLES = DoubleTracker.lv2

# The upstream generator uses only the build host's Python 3 standard library.
# Adapt std::clamp in temporary sources as in tools/dwarf.sh for C++14 targets.
define DOUBLE_TRACKER_BUILD_CMDS
	cd $(@D) && python3 -B tools/prepare.py
	mkdir -p $(@D)/dwarf/build/arm
	cd $(@D) && for f in src/*.cpp; do \
		sed 's/std::clamp(/dtClamp(/g' "$$f" > "dwarf/build/arm/$$(basename "$$f")" || exit 1; \
	done
	cd $(@D)/dwarf && $(TARGET_MAKE_ENV) $(TARGET_CXX) $(TARGET_CXXFLAGS) \
		-O3 -std=c++14 -fno-fast-math -ffp-contract=off -fno-rtti -fno-exceptions \
		-I. -I../src -Ibuild -Iinclude -include compat.hpp -fPIC -fvisibility=hidden \
		-shared $(TARGET_LDFLAGS) -Wl,--no-undefined -Wl,--as-needed \
		plugin.cpp build/arm/*.cpp -o build/stage/DoubleTracker.lv2/double-tracker.so
endef

define DOUBLE_TRACKER_INSTALL_TARGET_CMDS
	$(INSTALL) -d $(TARGET_DIR)/usr/lib/lv2/DoubleTracker.lv2
	cp -R $(@D)/dwarf/build/stage/DoubleTracker.lv2/. $(TARGET_DIR)/usr/lib/lv2/DoubleTracker.lv2/
	$(INSTALL) -m 0644 $(@D)/COPYING $(@D)/NOTICES.md $(TARGET_DIR)/usr/lib/lv2/DoubleTracker.lv2/
endef

$(eval $(generic-package))
