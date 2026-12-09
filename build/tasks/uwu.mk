# Copyright (C) 2017 Unlegacy-Android
# Copyright (C) 2017,2020 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

# -----------------------------------------------------------------
# PixelOS OTA update package

CUSTOM_TARGET_PACKAGE := $(PRODUCT_OUT)/uwuAOSP_$(CUSTOM_VERSION).zip
CUSTOM_FASTBOOT_PACKAGE := $(PRODUCT_OUT)/uwuAOSP_$(CUSTOM_VERSION)-fastboot.zip

MD5 := prebuilts/build-tools/path/$(HOST_PREBUILT_TAG)/md5sum

# beyond1q: post-process the OTA zip so ABL can boot it — replace boot.img with
# the Samsung-recipe boot (make_boot.py), drop recovery.img, re-sign with the
# product releasekey (matches otacert).
BOOT_FIX := device/samsung/beyond1q/boot_tools/fix_ota_boot.sh
OTA_SIGNAPK := $(HOST_OUT)/framework/signapk.jar
OTA_JAVA := prebuilts/jdk/jdk21/linux-x86/bin/java
OTA_JAVA_LIB := $(HOST_OUT)/lib64

$(CUSTOM_TARGET_PACKAGE): $(INTERNAL_OTA_PACKAGE_TARGET) $(INSTALLED_BOOTIMAGE_TARGET) $(BOOT_FIX)
	$(hide) JAVA_BIN=$(OTA_JAVA) JAVA_LIB=$(OTA_JAVA_LIB) bash $(BOOT_FIX) \
	    $(INTERNAL_OTA_PACKAGE_TARGET) \
	    $(INSTALLED_BOOTIMAGE_TARGET) \
	    $(CUSTOM_TARGET_PACKAGE) \
	    $(OTA_SIGNAPK) \
	    $(PRODUCT_DEFAULT_DEV_CERTIFICATE)
	$(hide) $(MD5) $(CUSTOM_TARGET_PACKAGE) | sed "s|$(PRODUCT_OUT)/||" > $(CUSTOM_TARGET_PACKAGE).md5sum
	@echo "Package Complete: $(CUSTOM_TARGET_PACKAGE)" >&2

.PHONY: uwu
uwu: $(CUSTOM_TARGET_PACKAGE) $(DEFAULT_GOAL)

$(CUSTOM_FASTBOOT_PACKAGE): $(INTERNAL_UPDATE_PACKAGE_TARGET)
	$(hide) ln -f $(INTERNAL_UPDATE_PACKAGE_TARGET) $(CUSTOM_FASTBOOT_PACKAGE)
	$(hide) $(MD5) $(CUSTOM_FASTBOOT_PACKAGE) | sed "s|$(PRODUCT_OUT)/||" > $(CUSTOM_FASTBOOT_PACKAGE).md5sum
	@echo "Package Complete: $(CUSTOM_FASTBOOT_PACKAGE)" >&2

.PHONY: uwu-f
uwu-f: $(CUSTOM_FASTBOOT_PACKAGE) $(DEFAULT_GOAL)
