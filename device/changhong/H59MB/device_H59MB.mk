# H59MB device product configuration
$(call inherit-product, device/changhong/msm8909-common/msm8909.mk)
$(call inherit-product, vendor/changhong/msm8909-common/msm8909-common-vendor.mk)

DEVICE_PACKAGE_OVERLAYS += device/changhong/H59MB/overlay

# Screen
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := hdpi

# Properties
PRODUCT_PROPERTY_OVERRIDES += \
    ro.sf.lcd_density=160 \
    qemu.hw.mainkeys=0 \
    persist.radio.multisim.config=dsds \
    ro.telephony.default_network=8 \
    ro.cutoff_voltage_mv=3200
