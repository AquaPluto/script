#!/bin/bash
#
#********************************************************************
#Author:            wangxiaochun
#QQ:                29308620
#Date:              2021-01-06
#FileName:          install_zabbix_server_src_for_centos8.sh
#URL:               http://www.wangxiaochun.com
#Description:       The test script
#Copyright (C):     2021 All rights reserved
#********************************************************************

ZABBIX_VER=5.0.13
INSTALL_DIR=/apps/zabbix_server
MYSQL_ZABBIX_PASS=123456
ZABBIX_IP=`hostname -I|awk '{print $1}'`
CPU=`grep -c processor /proc/cpuinfo`
. /etc/os-release 


color () {
    RES_COL=60
    MOVE_TO_COL="echo -en \\033[${RES_COL}G"
    SETCOLOR_SUCCESS="echo -en \\033[1;32m"
    SETCOLOR_FAILURE="echo -en \\033[1;31m"
    SETCOLOR_WARNING="echo -en \\033[1;33m"
    SETCOLOR_NORMAL="echo -en \E[0m"
    echo -n "$1" && $MOVE_TO_COL
    echo -n "["
    if [ $2 = "success" -o $2 = "0" ] ;then
        ${SETCOLOR_SUCCESS}
        echo -n $"  OK  "    
    elif [ $2 = "failure" -o $2 = "1"  ] ;then 
        ${SETCOLOR_FAILURE}
        echo -n $"FAILED"
    else
        ${SETCOLOR_WARNING}
        echo -n $"WARNING"
    fi
    ${SETCOLOR_NORMAL}
    echo -n "]"
    echo 
}

check() {
    local mem=`free | awk 'NR==2{print $2}'`
    [ $mem -lt  3798412 ] && { color "内存至少4G才能正常安装ZABBIX！" 1 ; exit 1; }
} 

check_os () {
    if [[ ! $ID =~ centos|rocky ]] ;then
        color  "不支持的操作系统!" 1
        exit
    fi 	
}

install_mysql(){
    yum -y install mysql-server
    systemctl enable --now mysqld
    mysql -uroot <<EOF
create database zabbix character set utf8 collate utf8_bin;
create user 'zabbix'@'localhost' identified by "$MYSQL_ZABBIX_PASS";
grant all privileges on zabbix.* to 'zabbix'@'localhost';
EOF
    [ $? -eq 0 ] && color "MySQL服务准备完成" 0 
    sleep 1
}

install_zabbix () {
    wget https://cdn.zabbix.com/zabbix/sources/stable/${ZABBIX_VER%.*}/zabbix-${ZABBIX_VER}.tar.gz -P /usr/local/src
    [ $? -eq 0 ] || { color "zabbix下载失败" 1; exit 1; }

    groupadd zabbix
    useradd -g zabbix zabbix

    yum -y install gcc make  pcre-devel libevent-devel net-snmp-devel libxml2-devel libcurl-devel mysql-devel java-1.8.0-openjdk-devel fping libcurl langpacks-zh_CN
    cd /usr/local/src
    tar xf zabbix-${ZABBIX_VER}.tar.gz
    cd zabbix-${ZABBIX_VER}

    ./configure --prefix=${INSTALL_DIR} --enable-server --enable-agent   --enable-java --with-mysql  --with-net-snmp --with-libcurl --with-libxml
    make -j $CPU
    make install 

    ln -s ${INSTALL_DIR}/sbin/* /usr/sbin/
    ln -s ${INSTALL_DIR}/bin/* /usr/bin/

    sed -i -e "/.*DBPassword=.*/c DBPassword=$MYSQL_ZABBIX_PASS" -e "/.*DBPassword=.*/c DBPassword=3306" ${INSTALL_DIR}/etc/zabbix_server.conf

    chown -R zabbix.zabbix /${INSTALL_DIR}

    mysql -uzabbix -p$MYSQL_ZABBIX_PASS zabbix  < /usr/local/src/zabbix-${ZABBIX_VER}/database/mysql/schema.sql 
    mysql -uzabbix -p$MYSQL_ZABBIX_PASS zabbix  < /usr/local/src/zabbix-${ZABBIX_VER}/database/mysql/images.sql 
    mysql -uzabbix -p$MYSQL_ZABBIX_PASS zabbix  < /usr/local/src/zabbix-${ZABBIX_VER}/database/mysql/data.sql 

    cat > /usr/lib/systemd/system/zabbix-server.service<<EOF
[Unit]
Description=Zabbix Server
After=syslog.target
After=network.target

[Service]
Environment="CONFFILE=${INSTALL_DIR}/etc/zabbix_server.conf"
TYPE=forking
Restart=on-failure
PIDFile=/tmp/zabbix_server.pid
KillMode=control-group
ExecStart=${INSTALL_DIR}/sbin/zabbix_server -c \$CONFFILE
ExecStop=/bin/kill -SIGTERM \$MAINPID
RestartSec=10s
TimeoutSec=infinity
[Install]
WantedBy=multi-user.target
EOF

    cat > /usr/lib/systemd/system/zabbix-agentd.service<<EOF
[Unit]
Description=Zabbix agent 
After=syslog.target
After=network.target

[Service]
Environment="CONFFILE=${INSTALL_DIR}/etc/zabbix_agentd.conf"
TYPE=forking
Restart=on-failure
PIDFile=/tmp/zabbix_agentd.pid
KillMode=control-group
ExecStart=${INSTALL_DIR}/sbin/zabbix_agentd -c \$CONFFILE
ExecStop=/bin/kill -SIGTERM \$MAINPID
RestartSec=10s
User=zabbix
Group=zabbix

[Install]
WantedBy=multi-user.target
EOF

    systemctl daemon-reload
    systemctl enable --now zabbix-server || { color "zabbix-server 服务启动失败" 1 ;exit 1; }
    systemctl enable --now zabbix-agentd || { color "zabbix-agentd 服务启动失败" 1 ;exit 1; }
    [ $? -eq 0 ] && color "ZABBIX服务启动成功" 0 
    sleep 1
}

install_php (){
    yum -y install httpd php-fpm php-gd php-xml php-json php-mysqlnd php-bcmath php-mbstring php-ldap
    cat >> /etc/php-fpm.d/www.conf <<EOF
php_value[date.timezone] = Asia/Shanghai
php_value[upload_max_filesize] = 20M
php_value[post_max_size] = 20M
php_value[max_execution_time] = 300
php_value[max_input_time] = 300
EOF
    systemctl enable --now httpd php-fpm
}

install_web () {
    mkdir /var/www/html/zabbix
    cp -a  /usr/local/src/zabbix-${ZABBIX_VER}/ui/. /var/www/html/zabbix/
    cat > /var/www/html/zabbix/conf/zabbix.conf.php <<EOF
<?php
// Zabbix GUI configuration file.
global \$DB;

\$DB['TYPE']     = 'MYSQL';
\$DB['SERVER']   = 'localhost';
\$DB['PORT']     = '3306';
\$DB['DATABASE'] = 'zabbix';
\$DB['USER']     = 'zabbix';
\$DB['PASSWORD'] = '${MYSQL_ZABBIX_PASS}';

// Schema name. Used for IBM DB2 and PostgreSQL.
\$DB['SCHEMA'] = '';
\$DB['ENCRYPTION']       = false;
\$DB['KEY_FILE']         = '';
\$DB['CERT_FILE']        = '';
\$DB['CA_FILE']          = '';
\$DB['VERIFY_HOST']      = false;
\$DB['CIPHER_LIST']      = '';

\$DB['DOUBLE_IEEE754']   = true;
\$ZBX_SERVER      = 'localhost';
\$ZBX_SERVER_PORT = '10051';
\$ZBX_SERVER_NAME = 'Zabbix_Server';

\$IMAGE_FORMAT_DEFAULT = IMAGE_FORMAT_PNG;
EOF

    chown -R apache.apache /var/www/html/zabbix
}

start () {
    systemctl enable --now httpd php-fpm
    systemctl is-active zabbix-server zabbix-agentd httpd php-fpm
    if [ $?  -eq 0 ];then  
        echo 
        color "ZABBIX${ZABBIX_VER}安装完成!" 0
        echo "-------------------------------------------------------------------"
        echo "请访问: http://$ZABBIX_IP/zabbix" 
    else
        color "ZABBIX ${ZABBIX_VER}安装失败!" 1
        exit
    fi

}

check
check_os
install_mysql
install_zabbix
install_php
install_web
start

