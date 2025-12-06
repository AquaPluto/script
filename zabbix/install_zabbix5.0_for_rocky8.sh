#!/bin/bash
#
#********************************************************************
#Author:            ChengErlong
#QQ:                2868618865
#Date:              2022-06-22
#FileName:          install_zabbix5.0_for_rocky8.sh
#URL:               http://www.ChengErlong.com
#Description:       The test script
#Copyright (C):     2022 All rights reserved
#********************************************************************
rpm -Uvh https://repo.zabbix.com/zabbix/5.0/rhel/8/x86_64/zabbix-release-5.0-1.el8.noarch.rpm
sed -i.bak 's#http://repo.zabbix.com#https://mirror.tuna.tsinghua.edu.cn/zabbix#' /etc/yum.repos.d/zabbix.repo
dnf clean all
dnf -y install zabbix-server-mysql zabbix-web-mysql zabbix-nginx-conf zabbix-agent2
dnf -y install  mysql-server
systemctl enable --now mysqld.service
cat <<EOF | mysql
create database zabbix character set utf8 collate utf8_bin;
create user zabbix@localhost identified by '123456';
grant all privileges on zabbix.* to zabbix@localhost;
EOF
zcat /usr/share/doc/zabbix-server-mysql*/create.sql.gz | mysql -uzabbix -p123456 zabbix
echo 'DBPassword=123456' >> /etc/zabbix/zabbix_server.conf
sed -ri 's/^#(\ +listen\ +80;)$/\1/' /etc/nginx/conf.d/zabbix.conf
sed -ri 's/^#(\ +server_name\ +)example\.com(;)$/\1www.zabbixtest.com\2/' /etc/nginx/conf.d/zabbix.conf
sed -ri 's/^.*Europe\/Riga$/php_value[date.timezone] = Asia\/Shanghai/' /etc/php-fpm.d/zabbix.conf
systemctl restart zabbix-server zabbix-agent2 nginx php-fpm
systemctl enable zabbix-server zabbix-agent2 nginx php-fpm
