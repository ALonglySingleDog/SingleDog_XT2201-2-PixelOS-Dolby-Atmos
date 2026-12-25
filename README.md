# 单身狗XT2201-2 PixelOS杜比全景声模块

**作者：单身狗的寂寞** · **版本：0.1** · **KernelSU**

适用于 Motorola XT2201-2（hiphi）的 PixelOS 16.2（Android 16，20260616 构建）。将 4.6.2 的 Lunaris 杜比全景声、空间音效与适配自原厂 Android 14 的 Dolby Codec2 软件解码器集成在一个模块中，无需预装 4.6.2 或 MotoCore。

## 功能

- **音效**：保留 4.6.2 的 Lunaris 界面、daxService、DMS、DAP 和 SST。
- **软件解码**：两个解码组件支持 AC-3、E-AC-3、E-AC-3 JOC 和 AC-4 四种格式。由 Android init 启动 Codec2 服务，实例为 `default9`。
- **系统集成**：通过 KernelSU 挂载文件，不替换平台 Codec2 框架或高通音频 HAL。模块不含操作按钮、检测探针或额外的功能开关。

软件解码不等于硬件直通或平台认证。酷我音乐、网易云音乐等应用仍可能不下发杜比音轨。本版本仅完成离线核对，未做实机验收。

## 安装与更新

1. 确认机型与系统版本匹配，并使用支持模块挂载和 `initrc` 注入的 KernelSU。安装脚本不检查机型，请先备份重要数据。不要使用热安装或延迟加载模式。
2. 若此前装过独立解码增量 `HiphiDolbyCodec2`，请先只停用该增量并重启。不要同时启用其他杜比音效模块。
3. 在 KernelSU 管理器中选择 `单身狗XT2201-2 PixelOS杜比全景声模块_v0.1_KernelSU.zip`，安装后重启。已有同 ID（`DolbyAtmosSpatialSoundLunaris`）的 4.6.2 或 0.1 可直接覆盖，无需先卸载或清除数据。
4. 开机后在 Lunaris 杜比应用内调整音效。要停用或卸载，在 KernelSU 中停用或移除模块并重启。

**安装包 SHA-256**（仅对应上述 KernelSU ZIP，不是源码 ZIP）：

```text
76e92ac208b81d44340aab8881b3c7a252092d8008ef72f0236f24de8aaf67de
```

## 设置与权限

- 启用时会将全局 `ro.product.model` 设为 `motorola edge 30 pro`，其他应用读取的型号也会随之变化。
- 覆盖安装时沿用原模块目录中的非空普通 DAX 和音效 XML 文件，不清理应用数据或 DAX 数据库。音乐流属性使用 4.6.2 默认值。
- 首次安装后，开机脚本为 Lunaris 允许使用情况访问，并为 Lunaris 和 daxService 关闭长期未使用时自动撤销权限的机制。相关命令见 [boot-completed.sh](boot-completed.sh)。

## 仓库结构

仓库直接展开自 0.1 完整安装包，除本说明外，文件和目录结构保持原样。脚本和配置可直接编辑；APK、原生服务和 `.so` 是预编译文件，不包含这些组件的原始工程。

| 路径 | 用途 |
| --- | --- |
| [module.prop](module.prop) | 模块名称、版本、作者及说明 |
| [customize.sh](customize.sh) | 安装、已有配置迁移、文件权限和标签 |
| [post-fs-data.sh](post-fs-data.sh) | 早期音频属性与 Dolby 数据目录 |
| [service.sh](service.sh) | 音效属性及 DMS 服务启动 |
| [boot-completed.sh](boot-completed.sh) | 首次安装的应用权限初始化 |
| [initrc/hiphi-c2.rc](initrc/hiphi-c2.rc) | Dolby Codec2 服务定义和启动时机 |
| [sepolicy.rule](sepolicy.rule) | SELinux 访问规则 |
| [system/](system/) | 应用、服务、音效与解码库、系统配置 |

如果自行重新打包，请直接压缩模块根目录中的文件及 `initrc/`、`system/`，不要把外层文件夹、`.git/` 或 `README.md` 放入安装包。确保 `module.prop` 位于 ZIP 根目录，脚本使用 LF 换行；保留脚本和 `system/vendor/bin/hw/` 下服务的可执行权限。直接安装请使用发布的 `_KernelSU.zip`，不要把 GitHub 自动生成的源码压缩包当成安装包。

## 致谢与许可

感谢 Rei Ryuki（Reiryuki）及 Lunaris 项目的贡献者。本模块保留上游 [LICENSE](LICENSE)。随附 APK、原生服务、库及其他第三方文件的权利归相应权利人所有，上游许可不代表这些二进制组件均采用 MIT 许可。
