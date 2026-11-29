# 长虹 C02（H59MB） CyanogenMod 13

长虹 C02（代号 `H59MB`，MSM8909 / ARMv7 / 480×854 / 1GB RAM）的 CyanogenMod 13（Android 6.0.1）移植仓库，基于原厂 YunOS（6.0.1）底包适配，`userdebug` 构建，日常功能已修通。

[![CyanogenMod](https://img.shields.io/badge/CyanogenMod-13-167C80.svg)](https://lineageos.org/)
[![Android](https://img.shields.io/badge/Android-6.0.1-3DDC84.svg?logo=android)](https://www.android.com/)
[![Kernel](https://img.shields.io/badge/Kernel-3.10.x-blue.svg?logo=linux)](https://www.kernel.org/)
[![设备](https://img.shields.io/badge/Device-Changhong%20C02-orange.svg)](https://github.com/xilin883/H59MB-cm13)

---

# About Device

长虹 C02（`ChanghongC02` / `H59MB`），2016 年的入门 4G 手机。

## Specifications

| 部件 | 规格 |
|------|------|
| CPU | 高通骁龙 210（MSM8909），四核 Cortex-A7 |
| GPU | Adreno 304 |
| 内存 | 1GB（实测 MemTotal ≈ 914 MB） |
| 存储 | 8GB（/data ≈ 4.4GB） |
| 出厂系统 | YunOS（Android 6.0.1） |
| 电池 | 2200 mAh（设备实测） |
| 屏幕 | 5.0 英寸 480×854 |
| 后置相机 | 500 万像素（原厂 HAL1 驱动） |
| 前置相机 | 30 万像素（GC030A） |

---

# Build Information

## Working

- 相机：后置 / 前置（复用原厂 `camera.msm8909.so` HAL1）
- 闪光灯（`SL610W1D`）
- Snap 相机（EXIF / 拍照流程修复）
- Wi-Fi、蓝牙
- 双卡 RIL
- 音频、触摸
- 加速度计（BMA220，原厂内核已支持）
- 自动旋转
- 刷机与救砖（TWRP）

## Broken / Bugs

- 光感（AP3426）与磁力计（AK09911）**未焊**，本机只有加速度计
- 无内核 root 方案（Android 6.0.1 暂无可用管理器）

---

# 仓库结构

```text
├── device/changhong/H59MB/          # 设备树（含原厂相机 HAL / sensor / chromatix / jpeg 等 blobs）
├── device/changhong/msm8909-common/ # 公共设备树
├── patches/frameworks_av/           # libcameraservice 的 YunOS 回调补丁
└── patches/packages_apps_Snap/      # Snap 相机的 EXIF / 拍照修复
```

# 编译步骤

1. **放置设备树**  
   将 `device/changhong/H59MB` 和 `device/changhong/msm8909-common` 复制到 CM13 源码树的 `device/changhong/` 下。

2. **打补丁**
   ```bash
   git -C frameworks/av apply patches/frameworks_av/0001-libcameraservice-yunos-callbacks.patch
   git -C packages/apps/Snap apply patches/packages_apps_Snap/0001-camera-exif-fixes.patch
   ```

3. **编译**
   ```bash
   source build/envsetup.sh
   lunch cm_H59MB-userdebug
   make -j16
   ```

# 构建产物

本仓库仅归档源码与补丁，不包含构建出的镜像；需要时按上面的步骤自行编译：

```bash
make -j16 systemimage bootimage recoveryimage
```

产物在 `out/target/product/H59MB/`（`system.img` / `boot.img` / `recovery.img`）。
`ro.build.flavor=cm_H59MB-userdebug`，`ro.build.version.release=6.0.1`。

# 已知说明

* 相机复用原厂 YunOS 的 `camera.msm8909.so`（HAL1），`CameraHardwareInterface.h` 中补入了 `set_yunos_CallBacks` 修正；
* Snap 相机做了 EXIF / 拍照流程修复；
* 刷机与救砖走 TWRP；本机 TWRP 基于原厂 3.10.49 内核；
* 仓库内预置的私有 blobs 均提取自原厂 YunOS 固件，仅供个人设备移植与学习使用。

# 许可

- 设备树相关文件遵循 [Apache-2.0](https://www.apache.org/licenses/LICENSE-2.0)。
- `device/changhong/H59MB/prebuilt/` 中的原厂 blobs 版权归长虹/高通及其各自权利人所有，仅供本机适配使用。

# Thanks to:

* [CyanogenMod](https://github.com/CyanogenMod) team
* 长虹 / 高通原厂固件与 blobs
* YunOS 原厂系统（相机 HAL 与 blobs 来源）
* [AOSP / CAF msm-3.10](https://source.android.com/)
* 以及所有参与测试的朋友
