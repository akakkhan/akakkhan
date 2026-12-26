#!/system/bin/sh
# Restore defaults on uninstall
for gov in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do
  [ -w "$gov" ] && echo schedutil > "$gov" 2>/dev/null
done
for t in /sys/class/thermal/thermal_zone*/mode; do
  [ -w "$t" ] && echo enabled > "$t" 2>/dev/null
done
echo "BGMI Perf module uninstalled."
exit 0
