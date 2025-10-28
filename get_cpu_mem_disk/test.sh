#!/bin/bash
# CPU 使用率监控脚本

# 设置输出文件
OUTPUT_FILE="/tmp/cpu_usage.log"

# 获取当前时间戳
timestamp=$(date "+%Y-%m-%d %H:%M:%S")

# 获取 CPU 使用率
cpu_usage=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/" | awk '{print 100 - $1 "%"}')

# 获取内存使用率
mem_usage=$(free -m | awk 'NR==2{printf "%.2f%", $3*100/$2 }')

# 获取磁盘使用率
disk_usage=$(df -h / | grep -v Filesystem | awk '{print $5}')

# 输出到日志文件
echo "$timestamp CPU Usage: $cpu_usage | Memory Usage: $mem_usage | Disk Usage: $disk_usage" >> $OUTPUT_FILE

