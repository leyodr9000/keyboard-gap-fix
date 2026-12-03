#!/system/bin/sh
module_dir=${0%/*}
/system/bin/sh "$module_dir/apply.sh" || exit $?
echo "Keyboard Gap Fix enabled. IME caption bar height is 0 dp."
