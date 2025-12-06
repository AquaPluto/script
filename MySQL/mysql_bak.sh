#!/bin/bash
#
#*******************************************#
#Author:                wujunlin
#QQ                     298155013
#Date:              2024-03-14
#FileName:          mysql_bak.sh
#URL:               http://www.baidu.com
#Description:       The test script
#Copyright (C):        2024 All rights reserved
#******************************************#

PASSWORD=123456
USER=root
TIME=`date +%F_%H:%M:%S`
DIR=/data/mysql

[ -d $DIR ] || mkdir -p $DIR

for db in `mysql -u${USER} -p${PASSWORD} -e 'show databases' 2> /dev/null | grep -Ewv 'information_schema|performance_schema|sys|Database'`;do mysqldump -u${USER} -p${PASSWORD} -B $db -F -E -R --triggers --single-transaction --source-data=2 --flush-privileges --default-character-set=utf8 --hex-blob | gzip > ${DIR}/${db}_${TIME}.sql.gz;done
