#!/system/bin/sh
api=$(getprop ro.build.version.sdk)
[ "$api" -ge 37 ] || abort "Requires Android 17 or later."
set_perm "$MODPATH/ImeCaptionOverlay.jar" 0 0 0444
ui_print "- Updates the original Keyboard Gap Fix module."
ui_print "- Reboot to apply, or use the module's Action button."
