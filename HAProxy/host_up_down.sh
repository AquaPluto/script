#!/bin/bash
#
#********************************************************************
#Author:            wangxiaochun
#QQ:                29308620
#Date:              2022-07-11
#FileName:          host_up_down.sh
#URL:               http://www.wangxiaochun.com
#Description:       The test script
#Copyright (C):     2022 All rights reserved
#********************************************************************

WEB_SERVERS="
10.0.0.101
10.0.0.102
"
for i in $WEB_SERVERS;do
    echo "set server  www.wang.org_nginx/$i state maint" | socat stdio /var/lib/haproxy/haproxy.sock
    ssh $i docker rm -f nginx
    ssh $i "echo  DOCKER $i WEBSITE $1 >   /data/www/index.html"
    ssh $i docker run -d -p 80:80 -v /data/www:/usr/share/nginx/html --name nginx nginx
    sleep 10
    echo "set server  www.wang.org_nginx/$i state ready" | socat stdio /var/lib/haproxy/haproxy.sock
done
