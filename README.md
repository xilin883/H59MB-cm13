# Changhong C02 (`H59MB`) — CyanogenMod 13 (Android 6.0.1)

长虹 C02（代号 `H59MB`，MSM8909 / ARMv7 / 480×854 / 1GB RAM）的 CyanogenMod 13（Android 6.0.1）移植仓库。

基于原厂 YunOS（6.0.1）底包适配，`userdebug` 构建，日常功能已修通。

## 仓库结构

```text
├── device/changhong/H59MB/          # 设备树（含原厂相机 HAL / sensor / chromatix / jpeg 等 blobs）
├── device/changhong/msm8909-common/ # 公共设备树
├── patches/frameworks_av/           # libcameraservice 的 YunOS 回调补丁
└── patches/packages_apps_Snap/      # Snap 相机的 EXIF / 拍照修复
```

## 编译步骤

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

## 构建产物

已构建的镜像可从 [Releases](../../releases) 下载（不放入 git，`system.img` 超过 GitHub 单文件 100MB 限制）：

| 文件 | 大小 | 说明 |
|---|---|---|
| `system.img` | 571MB | CM13 6.0.1 系统 |
| `boot.img` | 16MB | 引导镜像 |
| `recovery.img` | 18MB | 恢复镜像 |

`ro.build.flavor=cm_H59MB-userdebug`，`ro.build.version.release=6.0.1`。

## 已知说明

* 相机复用原厂 YunOS 的 `camera.msm8909.so`（HAL1），`CameraHardwareInterface.h` 中补入了 `set_yunos_CallBacks` 修正；
* Snap 相机做了 EXIF / 拍照流程修复；
* 刷机与救砖走 TWRP；本机 TWRP 基于原厂 3.10.49 内核；
* 仓库内预置的私有 blobs 均提取自原厂 YunOS 固件，仅供个人设备移植与学习使用。
