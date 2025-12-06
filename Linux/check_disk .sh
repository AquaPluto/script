#!/bin/bash
#
#*******************************************#
#Author:                wujunlin
#QQ                     298155013
#Date:              2024-01-10
#FileName:          check_disk.sh
#URL:               http://www.baidu.com
#Description:       The test script
#Copyright (C):        2024 All rights reserved
#******************************************#

#cat >> .mailrc <EOF
#set from=298155013@qq.com
#set smtp=smtp.qq.com
#set smtp-auth-user=298155013@qq.com
#set smtp-auth-password=esvnhbnqocirbicf
#set smtp-auth=login
#set ssl-verify=ignore

WARNING=80
while true;do
    df | grep '^\/dev\/sd*' | awk -F"%| +" '{print $5}' | while read use;do
        if [ $use -ge $WARNING ];then
            echo $use
            echo "Disk will be full from `hostname -I`" | mail -s "disk warning" 298155013@qq.com
        fi
    done
    sleep 10
done 

#df | sed -rn '/^\/dev\/sd/s#.* ([0-9]+)%.*#\1#p'
