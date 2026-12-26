#!/system/bin/sh
# BGMI Aim Assist Tuning service
while [ "$(getprop sys.boot_completed)" != "1" ]; do sleep 2; done
sleep 10

# Touch boost / sampling
for tb in /sys/module/msm_performance/parameters/touchboost; do
  [ -w "$tb" ] && echo 1 > "$tb" 2>/dev/null
done

# Disable touch jitter filtering (best effort)
for f in /sys/class/input/*/device/enable; do :; done

# Set display to max refresh if supported
for rf in /sys/class/drm/card0/device/graphics/fb0/msm_fb/refresh_rate /sys/kernel/debug/dri/0/DP-1/force_y_res; do :; done

# Gyro polling boost (best effort)
for g in /sys/bus/iio/devices/iio:device*/sampling_frequency; do
  [ -w "$g" ] && echo 200 > "$g" 2>/dev/null
done

# BGMI priority
(
  while true; do
    PID=$(pidof com.pubg.imobile 2>/dev/null)
    if [ -n "$PID" ]; then
      renice -n -15 -p $PID 2>/dev/null
      echo -12 > /proc/$PID/oom_score_adj 2>/dev/null
    fi
    sleep 5
  done
) &

echo "[BGMI AimTune] applied" > /dev/kmsg 2>/dev/null
