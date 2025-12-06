#!/bin/bash
#
#********************************************************************
#Author:            wangxiaochun
#QQ:                29308620
#Date:              2020-06-15
#FileName:          kvm-vm.sh
#URL:               http://www.wangxiaochun.com
#Description:       The test script
#Copyright (C):     2020 All rights reserved
#********************************************************************

SRC_IP=10.0.0.100
SRC_VM=ubuntu20.04-template
NET=10.0.0
BEGIN_IP=100
DOMAIN=wang.org

GREEN="echo -e \E[32;1m"
RED="echo -e \E[31;1m"
END="\E[0m"


PS3="请选择编号(1-5): "
ACTIONS="
查看当前的虚拟机
创建一个虚拟机
批量创建虚拟机
删除虚拟机
批量删除虚拟机
退出本程序
"

vm_menu () {
    select action in $ACTIONS;do
    case $REPLY in 
    1)
        show_vms
        vm_menu
        ;;
    2)
        create_single_vm
        vm_menu
        ;;
    3)
        create_batch_vm
        vm_menu
        ;;
    4)
        remove_vm
        vm_menu
        ;;
    5)
        remove_batch_vm
        vm_menu
        ;;
    6)
        exit
        ;;
    *)
        $RED"输入菜单编号错误,请重新输入!"$END
        ;;
    esac
    done
}


clone_vm () {
    virt-clone -o ${SRC_VM} -n $1  -f /data/kvm/images/$1.img
    virsh start $1
    while true;do
        nc -z ${SRC_IP} 22 && break || sleep 1
    done
    ${GREEN}"虚拟机名称: $1"${END}
}

config_vm () {
    sleep 3
    ssh root@${SRC_IP} sed -i "s#$SRC_IP#$1#" /etc/netplan/01-netcfg.yaml
    ssh root@${SRC_IP} hostnamectl set-hostname ${DEST_VM_NAME}.$DOMAIN
    ssh root@${SRC_IP} reboot &> /dev/null
    ${GREEN}"虚拟机IP地址: $1"${END}
}

create_batch_vm () {
	read -p "请输入新虚拟机名称前缀: " DEST_VM_NAME_PRE
    read -p "请输入虚拟机数量: " DEST_VM_NUM
    for i in $(eval echo {01..$DEST_VM_NUM});do
        DEST_VM_NAME=${DEST_VM_NAME_PRE}${i}
        clone_vm ${DEST_VM_NAME}
        config_vm ${NET}.$[i+BEGIN_IP]
    done
}

create_single_vm () {
    read -p "请输入新虚拟机名称: " DEST_VM_NAME
    read -p "请输入虚拟机IP: " DEST_VM_IP
    clone_vm ${DEST_VM_NAME}
    config_vm ${DEST_VM_IP}
}

remove_vm () {
    local remove_vm_name remove_vm_num
    virsh list --all | awk '{print $2}'
    read -p "请输入删除的虚拟机名称: " remove_vm_name
    remove_vm_num=$(virsh list --all |awk -v remove_vm_name=${remove_vm_name} '$2 == remove_vm_name && NR > 2'|wc -l)
    if [ ${remove_vm_num} -eq 1 ];then
        virsh destroy --domain $remove_vm_name
        virsh undefine --remove-all-storage  $remove_vm_name && $GREEN"删除虚拟机 $remove_vm_name 成功"$END || $RED"删除虚拟机 $remove_vm_name 失败!"$END
    else
        $RED"删除的虚拟机名称不正确!"$END
    fi
}

remove_batch_vm () {
    local remove_vm_name_pre remove_vm_list
    virsh list --all | awk '{print $2}'
    read -p "请输入批量删除的虚拟机名称前缀: " remove_vm_name_pre
    remove_vm_list=$(virsh list --all |awk -v remove_vm_name_pre=${remove_vm_name_pre} '$2 ~ remove_vm_name_pre && NR > 2 {print $2}')
    if [  "$remove_vm_list" ];then
        for i in $remove_vm_list;do
            virsh destroy  $i
            virsh undefine --remove-all-storage   $i && $GREEN"删除虚拟机 $i 成功"$END || $RED"删除虚拟机 $i 失败!"$END
        done
    else
        $RED"删除的虚拟机名称不正确!"$END
    fi

}

show_vms (){
    virsh list --all
}



vm_menu
