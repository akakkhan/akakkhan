#!/system/bin/sh
# Manual action script - apply optimizations now
MODDIR=${0%/*}
sh $MODDIR/service.sh &
echo "BGMI performance optimizations triggered."
exit 0
