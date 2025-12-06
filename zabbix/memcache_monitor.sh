#!/bin/bash
#Author:Zhang ShiJie
memcached_status(){
        M_PORT=$1
        M_COMMAND=$2
        echo -e "stats\nquit" | ncat  127.0.0.1 "$M_PORT" | grep "STAT $M_COMMAND" | awk '{print $3}'   #ubuntu使用ncat, 安装nmap
}
main(){
    case $1 in
        memcached_status)
            memcached_status $2 $3
                ;;
    esac
}

main $1 $2 $3
