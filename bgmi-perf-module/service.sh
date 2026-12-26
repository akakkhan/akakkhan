#!/system/bin/sh
# BGMI Performance - No FPS Drop service script
# Runs on boot (late_start service)

MODDIR=${0%/*}

# Wait for boot to complete
while [ "$(getprop sys.boot_completed)" != "1" ]; do
  sleep 2
done
sleep 10

# Disable thermal throttling (best effort)
for t in /sys/class/thermal/thermal_zone*/mode; do
  [ -w "$t" ] && echo disabled > "$t" 2>/dev/null
done

# Set CPU governor to performance
for gov in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do
  [ -w "$gov" ] && echo performance > "$gov" 2>/dev/null
done

# Set GPU governor to performance (Adreno/Mali best effort)
for gpu in /sys/class/kgsl/kgsl-3d0/devfreq/governor /sys/devices/platform/gpu.0/devfreq/gpu.0/governor; do
  [ -w "$gpu" ] && echo performance > "$gpu" 2>/dev/null
done

# I/O scheduler to noop for block devices
for sched in /sys/block/*/queue/scheduler; do
  [ -w "$sched" ] && echo noop > "$sched" 2>/dev/null
done

# VM tweaks
echo 10 > /proc/sys/vm/swappiness 2>/dev/null
echo 0 > /proc/sys/vm/dirty_background_ratio 2>/dev/null
echo 5 > /proc/sys/vm/dirty_ratio 2>/dev/null

# Disable sync
sync
echo 0 > /proc/sys/vm/dirty_writeback_centisecs 2>/dev/null

# Touch boost
for tb in /sys/module/msm_performance/parameters/touchboost; do
  [ -w "$tb" ] && echo 1 > "$tb" 2>/dev/null
done

# BGMI priority boost loop
(
  while true; do
    PID=$(pidof com.pubg.imobile 2>/dev/null)
    if [ -n "$PID" ]; then
      renice -n -20 -p $PID 2>/dev/null
      for tid in $(ls /proc/$PID/task 2>/dev/null); do
        renice -n -20 -p $tid 2>/dev/null
      done
      # Set oom adj to avoid killing
      echo -17 > /proc/$PID/oom_score_adj 2>/dev/null
    fi
    sleep 5
  done
) &

echo "[BGMI Perf] optimizations applied" > /dev/kmsg 2>/dev/null
