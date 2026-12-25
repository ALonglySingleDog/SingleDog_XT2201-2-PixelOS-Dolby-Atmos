#!/system/bin/sh
resetprop -n ro.product.model 'motorola edge 30 pro'
resetprop -n ro.vendor.audio.dolby.dax.support true
resetprop -n ro.vendor.dolby.dax.version DAX3_3.8.5.20_r1

DATA=/data/vendor/dolby
if [ ! -e "$DATA" ] && mkdir -m 0770 "$DATA"; then
  chown 1013:1013 "$DATA"
  chmod 0770 "$DATA"
  chcon u:object_r:vendor_data_file:s0 "$DATA"
fi
