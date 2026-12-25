#!/system/bin/sh
appops set org.lunaris.dolby GET_USAGE_STATS allow &&
appops set org.lunaris.dolby AUTO_REVOKE_PERMISSIONS_IF_UNUSED ignore &&
appops set com.dolby.daxservice AUTO_REVOKE_PERMISSIONS_IF_UNUSED ignore &&
rm -f "${0%/*}/boot-completed.sh"
