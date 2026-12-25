#!/system/bin/sh
resetprop -n ro.audio.ignore_effects false
resetprop -n ro.vendor.audio.moto_sst_supported true
resetprop -n ro.spatial.music_stream false
[ -n "$(getprop persist.vendor.audio_fx.current)" ] || resetprop -n persist.vendor.audio_fx.current dolby
resetprop -n ro.vendor.dolby.dax.version DAX3_3.8.5.20_r1
resetprop -n ro.dolby.mod_uuid false
resetprop -n ro.vendor.audio.dolby.dax.support true
resetprop -n ro.dolby.music_stream false
resetprop -n vendor.audio.dolby.ds2.enabled false
resetprop -n vendor.audio.dolby.ds2.hardbypass false

/vendor/bin/hw/vendor.dolby.hardware.dms@2.0-service &
