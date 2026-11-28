LOCAL_PATH := $(call my-dir)

# We build with a prebuilt (factory) kernel, so the qcom audio HAL's dependency
# on $(TARGET_OUT_INTERMEDIATES)/KERNEL_OBJ/usr has to be satisfied by hand:
# headers exported from the matching MSM8909 3.10.49 kernel source.
#
# The prerequisites are the exported header files themselves (not just the
# directory): directory mtimes do not change when files are added deeper down
# the tree, which would silently skip the refresh.
KERNEL_HEADERS_SRC := device/changhong/H59MB/prebuilt/kernel-headers
KERNEL_HEADERS_DST := $(TARGET_OUT_INTERMEDIATES)/KERNEL_OBJ/usr
KERNEL_HEADERS_FILES := $(shell find $(KERNEL_HEADERS_SRC) -type f)

$(KERNEL_HEADERS_DST): $(KERNEL_HEADERS_FILES)
	@echo "Populate kernel headers (prebuilt): $@"
	@rm -rf $@
	@mkdir -p $@
	$(hide) cp -a $(KERNEL_HEADERS_SRC)/. $@/
