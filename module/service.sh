#!/system/bin/sh
module_dir=${0%/*}

# The framework may clear shell-owned overlays during startup.
while [ "$(getprop sys.boot_completed)" != 1 ]; do
    sleep 2
done

attempt=0
while [ "$attempt" -lt 5 ]; do
    if /system/bin/sh "$module_dir/apply.sh"; then
        log -t KeyboardGapFix "IME caption bar height override is active"
        exit 0
    fi
    attempt=$((attempt + 1))
    sleep 2
done
log -t KeyboardGapFix "Unable to apply IME caption bar height override"
exit 1
