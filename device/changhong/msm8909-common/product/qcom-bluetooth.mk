# Init
PRODUCT_PACKAGES += \
    init.qcom.bt.sh

# Permissions
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:system/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:system/etc/permissions/android.hardware.bluetooth_le.xml

# Properties
PRODUCT_PROPERTY_OVERRIDES += \
    qcom.bluetooth.soc=smd \
    ro.bluetooth.dun=true \
    ro.bluetooth.hfp.ver=1.7 \
    ro.bluetooth.sap=true \
    ro.qualcomm.bt.hci_transport=smd

# The WCNSS BT combo on this board is driven over the two-channel SMD
# transport (bt_vendor_qcom.c: /dev/smd3 for CMD/EVT, /dev/smd2 for ACL), so
# the HCI HAL must be the MCT one (system/bt/hci/src/hci_hal_mct.c).  Without
# this the build falls back to the single-channel H4 HAL and the stack dies
# with "hal_open opened the wrong number of ports: got 2, expected 1".
BLUETOOTH_HCI_USE_MCT := true
