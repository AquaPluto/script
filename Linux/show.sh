#!/bin/bash

#总CPU占用率
CPU_TOTAL=0
#使用ps命令获取CPU占用率
CPU_VALUES=$(ps aux | awk 'NR!=1{print $3}')

#遍历所有CPU占用率，并累加
for CPU in $CPU_VALUES; do
    CPU_TOTAL=$(echo "$CPU_TOTAL + $CPU" | bc)
done

#已使用的物理内存
PHYSICAL_MEMORY_USED=`free -h | awk -F' +' 'NR!=1{print $3}' | head -1`
#已使用的Swap内存
SWAP_MEMORY_USED=`free -h | awk -F' +' 'NR!=1{print $3}' | tail -1`

#未使用的物理内存
PHYSICAL_MEMORY_UNUSED=`free -h | awk -F' +' 'NR!=1{print $4}' | head -1`
#未使用的Swap内存
SWAP_MEMORY_UNUSED=`free -h | awk -F' +' 'NR!=1{print $4}' | tail -1`

{
    printf "CPU_TOTAL: %.2f%%\n" $CPU_TOTAL
    echo "PHYSICAL_MEMORY_USED: $PHYSICAL_MEMORY_USED"
    echo "SWAP_MEMORY_USED: $SWAP_MEMORY_USED"
    echo "PHYSICAL_MEMORY_UNUSED: $PHYSICAL_MEMORY_UNUSED"
    echo "SWAP_MEMORY_UNUSED: $SWAP_MEMORY_UNUSED"
} >> /root/www/index.html
~                                 
