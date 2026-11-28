# Audio configuration (factory 6.0.1 files)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/audio/audio_policy.conf:system/etc/audio_policy.conf \
    $(LOCAL_PATH)/audio/audio_effects_vendor.conf:system/vendor/etc/audio_effects.conf \
    $(LOCAL_PATH)/audio/calmodule.cfg:system/vendor/etc/calmodule.cfg \
    $(LOCAL_PATH)/audio/audio_platform_info.xml:system/etc/audio_platform_info.xml \
    $(LOCAL_PATH)/audio/mixer_paths.xml:system/etc/mixer_paths.xml

ACDB_FILES := $(wildcard $(LOCAL_PATH)/audio/acdbdata/*/*)
PRODUCT_COPY_FILES += $(foreach f,$(ACDB_FILES),$(f):system/etc/acdbdata/$(notdir $(dir $(f)))/$(notdir $(f)))

PRODUCT_PROPERTY_OVERRIDES += \
    persist.audio.fluence.voicecall=true \
    persist.audio.fluence.voicerec=false \
    persist.audio.fluence.speaker=true \
    ro.qc.sdk.audio.fluencetype=none
