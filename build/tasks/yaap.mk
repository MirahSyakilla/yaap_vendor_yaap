YAAP_TARGET_PACKAGE := $(PRODUCT_OUT)/YAAP-$(YAAP_VERSION).zip
YAAP_TARGET_FILES_DIR := $(patsubst %.zip,%,$(BUILT_TARGET_FILES_PACKAGE))
YAAP_PUBLISHED_FASTBOOT_IMAGES := \
    boot.img \
    vendor_boot.img \
    dtbo.img \
    vbmeta.img \
    vbmeta_system.img
SHA256 := prebuilts/build-tools/path/$(HOST_PREBUILT_TAG)/sha256sum

.PHONY: otapackage yaap bacon
otapackage: $(INTERNAL_OTA_PACKAGE_TARGET)
yaap: otapackage
	$(hide) mv $(INTERNAL_OTA_PACKAGE_TARGET) $(YAAP_TARGET_PACKAGE)
	$(hide) for img in $(YAAP_PUBLISHED_FASTBOOT_IMAGES); do \
		if [ -f "$(YAAP_TARGET_FILES_DIR)/IMAGES/$$img" ]; then \
			cp -pf "$(YAAP_TARGET_FILES_DIR)/IMAGES/$$img" "$(PRODUCT_OUT)/$$img"; \
		fi; \
	done
	$(hide) $(SHA256) $(YAAP_TARGET_PACKAGE) | cut -d ' ' -f1 > $(YAAP_TARGET_PACKAGE).sha256sum
	$(hide) source ./vendor/yaap/tools/generate_json_build_info.sh $(YAAP_TARGET_PACKAGE)
	@echo -e ""
	@echo -e "${cya}Building ${bldcya}YAAP${txtrst}";
	@echo -e "	:::   :::   :::         :::     :::::::::  "
	@echo -e "	:+:   :+: :+: :+:     :+: :+:   :+:    :+: "
	@echo -e "	 +:+ +:+ +:+   +:+   +:+   +:+  +:+    +:+ "
	@echo -e "	  +#++: +#++:++#++: +#++:++#++: +#++:++#+  "
	@echo -e "	   +#+  +#+     +#+ +#+     +#+ +#+        "
	@echo -e "	   #+#  #+#     #+# #+#     #+# #+#        "
	@echo -e "	   ###  ###     ### ###     ### ###        "
	@echo -e "		Yet Another AOSP Project			   "
	@echo -e ""
	@echo -e "zip: "$(YAAP_TARGET_PACKAGE)
	@echo -e "sha256: `cat $(YAAP_TARGET_PACKAGE).sha256sum | cut -d ' ' -f 1`"
	@echo -e "size: `ls -lah $(YAAP_TARGET_PACKAGE) | cut -d ' ' -f 5`"
	@echo -e ""

bacon: yaap
