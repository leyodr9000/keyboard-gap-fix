#!/system/bin/sh
set -eu

module_dir=${0%/*}
overlay_name=KeyboardGapFixCaptionHeight
overlay_id=com.android.shell:$overlay_name
legacy_overlay_id=com.android.shell:ImeNavBarFix
height_resource=android:dimen/input_method_navigation_bar_height

list=$(cmd overlay list --user 0 android)
if ! printf '%s\n' "$list" | grep -Fq " $overlay_id"; then
    CLASSPATH="$module_dir/ImeCaptionOverlay.jar" \
        app_process /system/bin ImeCaptionOverlay "$overlay_name"
fi
if ! printf '%s\n' "$list" | grep -Fxq "[x] $overlay_id"; then
    cmd overlay enable --user 0 "$overlay_id"
fi
height=$(cmd overlay lookup --user 0 android "$height_resource")
case "$height" in
    *'-> 0.0dip'|0.0dip) ;;
    *) echo "Unexpected IME caption bar height: $height" >&2; exit 1 ;;
esac
if printf '%s\n' "$list" | grep -Fxq "[x] $legacy_overlay_id"; then
    cmd overlay disable --user 0 "$legacy_overlay_id"
fi
