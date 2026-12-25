#!/system/bin/sh
OLD=/data/adb/modules/DolbyAtmosSpatialSoundLunaris
[ "$MODPATH" = /data/adb/modules_update/DolbyAtmosSpatialSoundLunaris ] && [ ! -L "$MODPATH" ] || abort '请使用 KernelSU 管理器安装。'
V="$MODPATH/system/vendor"
OV="$OLD/vendor"
[ -d "$OV" ] && [ ! -L "$OV" ] || OV="$OLD/system/vendor"

# 仅迁移原安装目录内的普通 XML，不沿链接复制文件。
keep_xml() {
  [ -f "$1" ] && [ -s "$1" ] && [ "$(realpath "$1")" = "$1" ] || return 1
  [ "$(realpath "$2")" = "$2" ] && cp "$1" "$2" || abort '无法保留已有的音效配置。'
}

if keep_xml "$OV/etc/dolby/dax-default.xml" "$V/etc/dolby/dax-default.xml"; then
  rm -f "$MODPATH/boot-completed.sh" || abort '无法保留已有的应用权限设置。'
else
  sed -i 's/volume-leveler-enable value="true"/volume-leveler-enable value="false"/g' "$V/etc/dolby/dax-default.xml" || abort '无法写入音效默认值。'
  set_perm "$MODPATH/boot-completed.sh" 0 0 0755 || abort '无法设置首次启动权限。'
fi
keep_xml "$OLD/system/etc/audio_effects.xml" "$MODPATH/system/etc/audio_effects.xml" || :
keep_xml "$OV/etc/audio_effects.xml" "$V/etc/audio_effects.xml" || :
keep_xml "$OV/etc/audio/sku_taro/audio_effects.xml" "$V/etc/audio/sku_taro/audio_effects.xml" || :

set_perm "$MODPATH/system/etc/audio_effects.xml" 0 0 0644 u:object_r:system_file:s0 &&
set_perm_recursive "$V" 0 2000 0755 0644 u:object_r:vendor_file:s0 &&
set_perm_recursive "$V/etc" 0 2000 0755 0644 u:object_r:vendor_configs_file:s0 &&
set_perm "$V/bin/hw/vendor.dolby.hardware.dms@2.0-service" 0 2000 0755 u:object_r:vendor_file:s0 &&
set_perm "$V/bin/hw/vendor.dolby.media.c2@1.0-service" 0 2000 0755 u:object_r:mediacodec_exec:s0 &&
set_perm "$MODPATH/initrc/hiphi-c2.rc" 0 0 0644 &&
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755 &&
set_perm "$MODPATH/service.sh" 0 0 0755 || abort '无法设置模块文件权限。'
ui_print '- 安装完成，请重启。'
