# Kernel - use the factory (stock) 3.10.49 kernel, DTB is appended inside the image
BOARD_KERNEL_BASE := 0x80000000
BOARD_KERNEL_CMDLINE := console=ttyHSL0,115200,n8 console=tty0 androidboot.console=tty0 androidboot.hardware=qcom msm_rtb.filter=0x237 ehci-hcd.park=3 androidboot.bootdevice=7824900.sdhci lpm_levels.sleep_disabled=1 earlyprintk androidboot.selinux=permissive
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_RAMDISK_OFFSET := 0x01000000
ENABLE_CPUSETS := true

TARGET_PREBUILT_KERNEL := device/changhong/H59MB/prebuilt/kernel
