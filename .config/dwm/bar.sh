#!/bin/bash

cpu_load=$(uptime | awk -F'load average: ' '{print $2}' | cut -d, -f1)
cpu_temp=$(sensors | awk '/Tctl|Package id 0/ {print $2; exit}' | tr -d '+°C')
ram_used=$(free -h | awk '/^Mem:/ {print $3}')
ram_total=$(free -h | awk '/^Mem:/ {print $2}')
ram_perc=$(free | awk '/^Mem:/ {printf("%d%%", $3/$2 * 100)}')
gpu_temp=$(sensors | awk '
    /^amdgpu-pci-/ {gpu=1; next}
    gpu && /^edge:/ {print $2; exit}
' | tr -d '+°C')
[ -z "$gpu_temp" ] && gpu_temp="N/A"
gpu_load=$(radeontop -d - -l 1 2>/dev/null | grep -oP 'gpu \K[0-9.]+')
[ -z "$gpu_load" ] && gpu_load="N/A"
disk_used=$(df -h / | awk 'NR==2 {print $3 "/" $2 " (" $5 ")"}')
uptime_info=$(uptime -p)
time_info=$(date "+%Y-%m-%d %H:%M:%S")
status="  $time_info | $uptime_info | CPU: $cpu_load ($cpu_temp°C) | GPU: $gpu_load% ($gpu_temp°C) | RAM: $ram_used/$ram_total ($ram_perc) | Disk: $disk_used  "
xsetroot -name "$status"
