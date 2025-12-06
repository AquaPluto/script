#
#********************************************************************
#Author:		    1amyoo
#QQ: 			    192614911
#Date: 			    2021-05-30
#FileName：		    all_test.sh
#URL: 			    www.1amyoo.top
#Description：		The test script
#Copyright (C): 	2021 All rights reserved
#********************************************************************


version() {
sed -rn 's#^.* ([0-9]+)\..*#\1#p' /etc/redhat-release
}

setalias(){
cat >>~/.bashrc <<EOF
alias cdnet="cd /etc/sysconfig/network-scripts"
alias vimeth1="vim /etc/sysconfig/network-scripts/ifcfg-eth0"
alias scandisk="echo '- - -' > /sys/class/scsi_host/host0/scan;echo '- - -' > /sys/class/scsi_host/host1/scan;echo '- - -' > /sys/class/scsi_host/host2/scan"
alias yy='yum -y install'
alias ys='yum search'
alias yc='yum clean all'
alias yu='yum -y update'
alias yd='yum -y remove'
alias fd='systemctl stop firewalld.service'
alias fdd='systemctl disable --now firewalld.service'
alias fw='firewall-cmd --state'
alias fo='systemctl start firewalld.service'
alias fr='systemctl restart firewalld.service'
alias net='service network restart'
alias sr='systemctl restart'
alias ss='systemctl start '
alias st='systemctl stop'
alias sd='systemctl daemon-reload'
alias sa='systemctl status'
alias sn='systemctl enable --now'
alias yp='yum provides'
alias ss='netstat'
EOF
echo -e "\033[36mcentos`version` 别名设置完成！ \033[0m"
}

mail(){
read -p "$(echo -e '\033[1;32m请输入QQ号:\033[0m')" USE
read -p "$(echo -e '\033[1;32m请输入smtp验证码:\033[0m')" smt
cat >~/.mailrc <<EOF
set from=$USE@qq.com
set smtp=smtp.qq.com
set smtp-auth-user=$USE@qq.com
set smtp-auth-password=$smt
set smtp-auth=login
set ssl-verify=ignore
EOF
echo -e "\033[36mcentos`version` 邮箱服务设置完成！ \033[0m"
}

selinux(){
sed -ri.bak 's/^(SELINUX=).*/\1disabled/' /etc/selinux/config
echo -e "\033[36mcentos`version` selinux关闭！ \033[0m"
}

firewall(){
version | while read ov ;do
        if [ $ov -eq 6 ];then
                chkconfig iptables off
                echo -e "\033[36mcentos`version` 防火墙已经关闭！ \033[0m"
        else
                systemctl disable --now firewalld &> /dev/null
                echo -e "\033[36mcentos`version` 防火墙已经关闭！ \033[0m"
        fi
done
}

set_yum_centos8(){
mkdir /etc/yum.repos.d/backup
mv /etc/yum.repos.d/*.repo /etc/yum.repos.d/backup
cat > /etc/yum.repos.d/base.repo <<EOF
[BaseOS]
name=BaseOS
baseurl=https://mirrors.aliyun.com/centos/\$releasever/BaseOS/\$basearch/os/
        https://mirrors.huaweicloud.com/centos/\$releasever/BaseOS/\$basearch/os/
        https://mirrors.cloud.tencent.com/centos/\$releasever/BaseOS/\$basearch/os/
        https://mirrors.tuna.tsinghua.edu.cn/centos/\$releasever/BaseOS/\$basearch/os/
        http://mirrors.163.com//centos/\$releasever/BaseOS/\$basearch/os/
        http://mirrors.sohu.com/centos/\$releasever/BaseOS/\$basearch/os/ 
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-centosofficial

[AppStream]
name=AppStream
baseurl=https://mirrors.aliyun.com/centos/\$releasever/AppStream/\$basearch/os/
        https://mirrors.huaweicloud.com/centos/\$releasever/AppStream/\$basearch/os/
        https://mirrors.cloud.tencent.com/centos/\$releasever/AppStream/\$basearch/os/
        https://mirrors.tuna.tsinghua.edu.cn/centos/\$releasever/AppStream/\$basearch/os/
        http://mirrors.163.com/centos/\$releasever/AppStream/\$basearch/os/
        http://mirrors.sohu.com/centos/\$releasever/AppStream/\$basearch/os/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-centosofficial

[EPEL]
name=EPEL
baseurl=https://mirrors.aliyun.com/epel/\$releasever/Everything/\$basearch/
        https://mirrors.huaweicloud.com/epel/\$releasever/Everything/\$basearch/
        https://mirrors.cloud.tencent.com/epel/\$releasever/Everything/\$basearch/
        https://mirrors.tuna.tsinghua.edu.cn/epel/\$releasever/Everything/\$basearch/
gpgcheck=1
gpgkey=https://mirrors.aliyun.com/epel/RPM-GPG-KEY-EPEL-\$releasever

[extras]
name=extras
baseurl=https://mirrors.aliyun.com/centos/\$releasever/extras/\$basearch/os/
        https://mirrors.huaweicloud.com/centos/\$releasever/extras/\$basearch/os/
        https://mirrors.cloud.tencent.com/centos/\$releasever/extras/\$basearch/os/
        https://mirrors.tuna.tsinghua.edu.cn/centos/\$releasever/extras/\$basearch/os/
        http://mirrors.163.com/centos/\$releasever/extras/\$basearch/os/
        http://mirrors.sohu.com/centos/\$releasever/extras/\$basearch/os/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-centosofficial
enabled=1

[centosplus]
name=centosplus
baseurl=https://mirrors.aliyun.com/centos/\$releasever/centosplus/\$basearch/os/
        https://mirrors.huaweicloud.com/centos/\$releasever/centosplus/\$basearch/os/
        https://mirrors.cloud.tencent.com/centos/\$releasever/centosplus/\$basearch/os/
        https://mirrors.tuna.tsinghua.edu.cn/centos/\$releasever/centosplus/\$basearch/os/
        http://mirrors.163.com/centos/\$releasever/centosplus/\$basearch/os/
        http://mirrors.sohu.com/centos/\$releasever/centosplus/\$basearch/os/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-centosofficial
EOF
dnf clean all
dnf repolist
echo -e "\033[36mcentos`version` 设置完成！ \033[0m"
}

set_yum_centos7(){
mkdir /etc/yum.repos.d/backup
mv /etc/yum.repos.d/*.repo /etc/yum.repos.d/backup
cat > /etc/yum.repos.d/base.repo <<EOF
[base]
name=base
baseurl=https://mirrors.aliyun.com/centos/\$releasever/os/\$basearch/ 
        https://mirrors.huaweicloud.com/centos/\$releasever/os/\$basearch/ 
        https://mirrors.cloud.tencent.com/centos/\$releasever/os/\$basearch/
        https://mirrors.tuna.tsinghua.edu.cn/centos/\$releasever/os/\$basearch/
        http://mirrors.163.com/centos/\$releasever/os/\$basearch/
        http://mirrors.sohu.com/centos/\$releasever/os/\$basearch/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-\$releasever

[epel]
name=epel
baseurl=https://mirrors.aliyun.com/epel/\$releasever/\$basearch/
        https://mirrors.huaweicloud.com/epel/\$releasever/\$basearch/
        https://mirrors.cloud.tencent.com/epel/\$releasever/\$basearch/
        https://mirrors.tuna.tsinghua.edu.cn/epel/\$releasever/\$basearch/
gpgcheck=1
gpgkey=https://mirrors.aliyun.com/epel/RPM-GPG-KEY-EPEL-\$releasever

[extras]
name=extras
baseurl=https://mirrors.aliyun.com/centos/\$releasever/extras/\$basearch/
        https://mirrors.huaweicloud.com/centos/\$releasever/extras/\$basearch/
        https://mirrors.cloud.tencent.com/centos/\$releasever/extras/\$basearch/
        https://mirrors.tuna.tsinghua.edu.cn/centos/\$releasever/extras/\$basearch/
        http://mirrors.163.com/centos/\$releasever/extras/\$basearch/
        http://mirrors.sohu.com/centos/\$releasever/extras/\$basearch/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-\$releasever

[updates]
name=updates
baseurl=https://mirrors.aliyun.com/centos/\$releasever/updates/\$basearch/
        https://mirrors.huaweicloud.com/centos/\$releasever/updates/\$basearch/
        https://mirrors.cloud.tencent.com/centos/\$releasever/updates/\$basearch/
        https://mirrors.tuna.tsinghua.edu.cn/centos/\$releasever/updates/\$basearch/
        http://mirrors.163.com/centos/\$releasever/updates/\$basearch/
        http://mirrors.sohu.com/centos/\$releasever/updates/\$basearch/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-\$releasever

[centosplus]
name=centosplus
baseurl=https://mirrors.aliyun.com/centos/\$releasever/centosplus/\$basearch/
        https://mirrors.huaweicloud.com/centos/\$releasever/centosplus/\$basearch/
        https://mirrors.cloud.tencent.com/centos/\$releasever/centosplus/\$basearch/
        https://mirrors.tuna.tsinghua.edu.cn/centos/\$releasever/centosplus/\$basearch/
        http://mirrors.163.com/centos/\$releasever/centosplus/\$basearch/
        http://mirrors.sohu.com/centos/\$releasever/centosplus/\$basearch/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-\$releasever
EOF
yum clean all
yum repolist
echo -e "\033[36mcentos`version` 设置完成！ \033[0m"
}


set_yum_centos6(){
mkdir /etc/yum.repos.d/backup
mv /etc/yum.repos.d/*.repo /etc/yum.repos.d/backup
cat > /etc/yum.repos.d/base.repo <<EOF
[base]
name=base
baseurl=https://mirrors.cloud.tencent.com/centos/\$releasever/os/\$basearch/
        http://mirrors.sohu.com/centos/\$releasever/os/\$basearch/
        https://mirrors.aliyun.com/centos-vault/\$releasever.10/os/\$basearch/ 
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-\$releasever

[epel]
name=epel
baseurl=https://mirrors.cloud.tencent.com/epel/\$releasever/\$basearch/
gpgcheck=1
gpgkey=https://mirrors.cloud.tencent.com/epel/RPM-GPG-KEY-EPEL-\$releasever

[extras]
name=extras
baseurl=https://mirrors.cloud.tencent.com/centos/\$releasever/os/\$basearch/
        http://mirrors.sohu.com/centos/\$releasever/extras/\$basearch/
        https://mirrors.aliyun.com/centos-vault/\$releasever.10/extras/\$basearch/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-\$releasever

[updates]
name=updates
baseurl=https://mirrors.cloud.tencent.com/centos/\$releasever/os/\$basearch/
        http://mirrors.sohu.com/centos/\$releasever/updates/\$basearch/
        https://mirrors.aliyun.com/centos-vault/\$releasever.10/updates/\$basearch/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-\$releasever

[centosplus]
name=centosplus
baseurl=https://mirrors.cloud.tencent.com/centos/\$releasever/os/\$basearch/
        http://mirrors.sohu.com/centos/\$releasever/centosplus/\$basearch/
        https://mirrors.aliyun.com/centos-vault/\$releasever.10/centosplus/\$basearch/
gpgcheck=1
gpgkey=file:///etc/pki/rpm-gpg/RPM-GPG-KEY-CentOS-\$releasever
EOF
yum clean all
yum repolist                                                                                                
echo -e "\033[36mcentos`version` 设置完成！ \033[0m"
}


yum1(){
version | while read ov2 ;do
	if [ $ov2 -eq 8 ];then
		set_yum_centos8
	elif [ $ov2 -eq 7 ];then    
		set_yum_centos7
	else
		set_yum_centos6    
	fi
done
}

install(){
yum -y install gcc make autoconf gcc-c++ glibc glibc-devel pcre pcre-devel openssl openssl-devel systemd-devel zlib-devel vim lrzsz tree tmux lsof tcpdump wget net-tools iotop bc bzip2 zip unzip nfs-utils man-pages
echo -e "\033[36mcentos`version` 基础软件安装完成！ \033[0m"
} 

seteth(){
ETHNAME=`ip addr | sed -nr '/^2/s#^.* ([a-z]+[0-9]+).*#\1#p'`
#修改网卡名称配置文件
sed -ri.bak '/^GRUB_CMDLINE_LINUX=/s@"$@ net.ifnames=0"@' /etc/default/grub 
grub2-mkconfig -o /boot/grub2/grub.cfg >& /dev/null
                                     
#修改网卡文件名
mv /etc/sysconfig/network-scripts/ifcfg-${ETHNAME} /etc/sysconfig/network-scripts/ifcfg-eth0

echo -e "\033[36mcentos`version` 设置完成！ \033[0m"
}

check_ip(){
local IP=$1
VALID_CHECK=$(echo $IP|awk -F. '$1<=255&&$2<=255&&$3<=255&&$4<=255{print "yes"}')
if echo $IP|grep -E "^[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}$" >/dev/null; then
	if [ $VALID_CHECK == "yes" ]; then
		echo "IP $IP  available!"
		return 0
	else
		echo "IP $IP not available!"
		return 1
	fi
else
	echo "IP format error!"
	return 1
fi
}

setip(){
while true; do
	read -p "input ip:"  IP
	check_ip $IP
	[ $? -eq 0 ] && break
done
cat > /etc/sysconfig/network-scripts/ifcfg-eth0 <<EOF
DEVICE=eth0
NAME=eth0
BOOTPROTO=none
ONBOOT=yes
IPADDR=$IP
PREFIX=24
GATEWAY=10.0.0.2
DNS1=223.5.5.5
DNS2=223.6.6.6
EOF
echo -e "\033[36mcentos`version` ip设置完成！ \033[0m"
}

net(){                                                       if [ $(version) -eq 6 ];then 
	setip
else
	seteth
	setip
fi
}


host_name78(){
read -p "请输入主机名:"  HOST
hostnamectl set-hostname $HOST
echo -e "\033[36mcentos`version` hostname设置完成！ \033[0m"
}

host_name6(){
read -p "请输入主机名:"  HOST
sed -i.bak -r '/^HOSTNAME/s#^(HOSTNAME=).*#\1'$HOST'#' /etc/sysconfig/network
echo -e "\033[36mcentos`version` hostname设置完成！ \033[0m"
}

host_name(){
if [ $(version) -eq 6 ];then 
	host_name6
else
	host_name78
fi
}

ps1(){
color1="echo -e \033[31m"
color2="echo -e \033[32m"
color3="echo -e \033[33m"
color4="echo -e \033[36m"
color5="echo -e \033[35m"
colorEnd="\033[0m"

    ${color1}31 红色${colorEnd}
	 ${color2}32 绿色${colorEnd}
	 ${color3}33 黄色${colorEnd}
	 ${color4}36 蓝色${colorEnd}
    ${color5}35 紫色${colorEnd}
    read -p "$(echo -e '\033[1;32m请输入需要的颜色，例如32绿色:\033[0m')" bashColor

echo "export PS1='\[\e[1;${bashColor}m\][\u@\h \W]\$\[\e[0m\]'">> ~/.bashrc

echo -e "\033[36mcentos`version` ps1设置完成！ \033[0m"
#echo "centos`version` ps1 complete!"
}

set_vim(){
cat >~/.vimrc <<EOF  
set ts=4
set expandtab
set ignorecase
set cursorline
set autoindent
set number
autocmd BufNewFile *.sh exec ":call SetTitle()"
func SetTitle()
	if expand("%:e") == 'sh'
	call setline(1,"#!/bin/bash") 
	call setline(2,"#") 
	call setline(3,"#********************************************************************") 
	call setline(4,"#Author:		    1amyoo") 
	call setline(5,"#QQ: 			    192614911") 
	call setline(6,"#Date: 			    ".strftime("%Y-%m-%d"))
	call setline(7,"#FileName：		    ".expand("%"))
	call setline(8,"#URL: 			    www.1amyoo.top")
	call setline(9,"#Description：		The test script") 
	call setline(10,"#Copyright (C): 	".strftime("%Y")." All rights reserved")
	call setline(11,"#********************************************************************") 
	call setline(12,"") 
	endif
endfunc
autocmd BufNewFile * normal G
EOF
echo -e "\033[36m centos`version`vimrc设置完成！ \033[0m"
#echo "centos`version`vimrc complete!"
}

set_ssh(){
getenforce|grep -i enforce && setenforce 0
		read -p "$(echo -e '\033[1;32m请输入端口:\033[0m')" sshPort
        sed -i "/\bPort\b/cPort ${sshPort:-1926}" /etc/ssh/sshd_config  
		systemctl restart sshd.service
		systemctl status sshd.service
}

set_key(){

read -p "$(echo -e '\033[1;32m请输入主机:\033[0m')" IPLIST
read -p "$(echo -e '\033[1;32m请输入密码:\033[0m')" sshpass
rpm -q sshpass &> /dev/null || yum -y install sshpass  
[ -f /root/.ssh/id_rsa ] || ssh-keygen -f /root/.ssh/id_rsa  -P ''
export SSHPASS=$sshpass
for IP in $IPLIST;do
    sshpass -e ssh-copy-id -o StrictHostKeyChecking=no $IP &> /dev/null 
    done 
    echo -e "\033[36m成功！\033[0m"
}


reboot_all(){
COLOR='echo -e \E[01;31m'
End='\033[0m'
while :;do
echo -e "\033[1;36m  1.设置别名      \033[0m"
echo -e "\033[1;36m  2.设置邮箱      \033[0m"
echo -e "\033[1;36m  3.关闭防火墙    \033[0m"
echo -e "\033[1;36m  4.关闭selinux   \033[0m"
echo -e "\033[1;36m  5.设置yum源     \033[0m"
echo -e "\033[1;36m  6.安装常用软件  \033[0m"
echo -e "\033[1;36m  7.修改ip地址    \033[0m"
echo -e "\033[1;36m  8.设置主机名    \033[0m"
echo -e "\033[1;36m  9.设置ps1       \033[0m"
echo -e "\033[1;36m  10.设置vim格式   \033[0m"
echo -e "\033[1;36m  11.设置shh端口号 \033[0m"
echo -e "\033[1;36m  12.设置key验证 \033[0m"
echo -e "\033[1;36m  13.退出         \033[0m"
echo -e "\033[1;36m  14.安装1-6所有选项\033[0m"
echo -e "\033[1;36m  15.重启   \033[0m"

read -p "$(echo -e '\033[1;32m请输入你的选项:\033[0m')" option
  case $option in
1)
    setalias
     ;;
2)
    mail
     ;;
3)
    firewall
     ;;
4)
    selinux
     ;;
5)   
    yum1
     ;;
6)
    install
    ;;
7)
    net
    ;;
8)
    host_name
    ;;
9)
    ps1
    ;;
10)
    set_vim
    ;;
11)
    set_ssh
    ;;
12)
    set_key
    ;;
13)
    break
    ;;
14)
    setalias
    mail
    firewall
    selinux
    yum
    install
    ;;
15)
    reboot
    ;;
*)
   echo "Please try again if you have input error"
   ;;
esac
done

}












install_httpd(){
PACK='httpd-2.4.46.tar.gz'
PACK1='apr-1.7.0.tar.bz2'
PACK2='apr-util-1.6.1.tar.bz2'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'

if [ -f $DIR$PACK ];then
    ins_httpd
else
    $COLOR"源码包不存在！开始下载！"$END
    yum -y install wget &> /dev/null
    wget -P $DIR https://mirrors.tuna.tsinghua.edu.cn/apache//httpd/$PACK
if [ $? -eq 0 ];then
$COLOR"下载成功！！"$END
else
$COLOR"下载失败，请检查网络配置！！"$END
exit
fi
     wget -P $DIR https://mirrors.bfsu.edu.cn/apache//apr/$PACK1
if [ $? -eq 0 ];then
$COLOR"下载成功！！"$END
else
$COLOR"下载失败，请检查网络配置！！"$END
exit
fi
    wget -P $DIR https://mirrors.bfsu.edu.cn/apache//apr/$PACK2
if [ $? -eq 0 ];then
$COLOR"下载成功！！"$END
   ins_httpd    
else
$COLOR"下载失败，请检查网络配置！！"$END
exit
fi
fi
}



ins_httpd(){
#num=$(rpm -qa|grep -c httpd)
#if [ $num -gt 0 ];then
#   echo "httpd已经安装！"
#else




#wget https://mirrors.tuna.tsinghua.edu.cn/apache//httpd/httpd-2.4.46.tar.gz

H='httpd-2.4.46'
H_FILES='httpd-2.4.46.tar.gz'
H_PREFIX='/apps/httpd'
a='apr-1.7.0.tar.bz2'
b='apr-util-1.6.1.tar.bz2'
c='apr-1.7.0'
d='apr-util-1.6.1'
COLOR='echo -e \E[01;31m'
END='\E[0m'
YUM_PACK='gcc gcc-c++ expat-devel perl net-tools'
DIR='/usr/local/src/'


#systemctl stop firewalld &> /dev/null

#setenforce 0 &> /dev/null

$COLOR "开始下载依赖"$END

yum -y install $YUM_PACK &> /dev/null
 
#wget https://mirrors.tuna.tsinghua.edu.cn/apache//httpd/httpd-2.4.46.tar.gz &> /dev/null

#wget https://mirrors.bfsu.edu.cn/apache//apr/apr-1.7.0.tar.bz2 &> /dev/null

#wget https://mirrors.bfsu.edu.cn/apache//apr/apr-util-1.6.1.tar.bz2 &> /dev/null

$COLOR "开始解压文件"$END

cd $DIR

mkdir /apps &> /dev/null

sleep 2

if [[ ! -f $DIR$a ]];then
         $COLOR "$a 不存在！请检查文件!"$END
elif [[ ! -f $DIR$b ]];then
         $COLOR "$b 不存在！ 请检查文件!"$END
elif [[ ! -f $DIR$H_FILES ]];then
         $COLOR "$H_FILES 不存在！ 请检查文件"$END
else

cd $DIR
      tar xf $a
      tar xf $b
      tar xf $H_FILES
fi

cd $DIR

mv $c $H/srclib/apr
mv $d $H/srclib/apr-util
cd $H

$COLOR "开始编译安装"$END

sleep 2

./configure --prefix=/apps/httpd  --enable-so --enable-ssl --enable-cgi --enable-rewrite --with-zlib --with-pcre --with-included-apr --enable-modules=most --enable-mpms-shared=all --with-mpm=event &> /dev/null

   
make -s &> /dev/null
make install -s &> /dev/null

$COLOR "开始准备配置文件"$END

sleep 2

echo 'PATH=/apps/httpd/bin:$PATH' > /etc/profile.d/lamp.sh
source /etc/profile.d/lamp.sh

useradd -s /sbin/nologin -r -u 88 apache &> /dev/null

sed -i 's/#ServerName www.example.com:80/ServerName www.example.com/g' /apps/httpd/conf/httpd.conf 

sed -ir "/^Group.*/c Group apache" /apps/httpd/conf/httpd.conf

sed -ir "/^User.*/c User apache" /apps/httpd/conf/httpd.conf

cat >> /usr/lib/systemd/system/httpd.service << EOF
[Unit]
Description=The Apache HTTP Server
After=network.target remote-fs.target nss-lookup.target
Documentation=man:httpd(8)
Documentation=man:apachectl(8)
[Service]
Type=forking
#EnvironmentFile=/etc/sysconfig/httpd
ExecStart=/apps/httpd/bin/apachectl start
#ExecStart=/apps/httpd/bin/httpd $OPTIONS -k start
ExecReload=/apps/httpd/bin/apachectl graceful
#ExecReload=/apps/httpd/bin/httpd $OPTIONS -k graceful
ExecStop=/apps/httpd/bin/apachectl stop
KillSignal=SIGCONT
PrivateTmp=true
[Install]
WantedBy=multi-user.target
EOF

sleep 2

apachectl start

ss -ntlp|grep -wq 80
if [ $? -eq 0 ];then
   $COLOR "http 安装成功!"$END
   exit
else
   $COLOR "http安装失败!"$END
   exit
fi
sleep 2

#fi

}


install_mysql(){
PACK='mysql-5.7.31-linux-glibc2.12-x86_64.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'

if [ -f $DIR$PACK ];then
    ins_mysql
else
    $COLOR"源码包不存在！开始下载！"$END
    yum -y install wget &> /dev/null
    wget -P $DIR https://mirrors.tuna.tsinghua.edu.cn/mysql/downloads/MySQL-5.7/$PACK
if [ $? -eq 0 ];then
$COLOR"下载成功！！"$END
    ins_mysql
else
$COLOR"下载失败，请检查网络配置！！"$END
exit
fi
fi
}

#mysql安装
ins_mysql() {
DIR='/usr/local/src/'


cd $DIR

. /etc/init.d/functions 
SRC_DIR=`pwd`
#MYSQL='mariadb-10.2.38-linux-systemd-x86_64.tar.gz'
#MYSQL='mysql-8.0.23-linux-glibc2.12-x86_64.tar.xz'
MYSQL='mysql-5.7.31-linux-glibc2.12-x86_64.tar.gz '
COLOR='echo -e \E[01;31m'
END='\E[0m'
MYSQL_ROOT_PASSWORD=123

#wget https://mirrors.tuna.tsinghua.edu.cn/mysql/downloads/MySQL-8.0/$MYSQL

#wget https://mirrors.tuna.tsinghua.edu.cn/mysql/downloads/MySQL-5.7/$MYSQL

mkdir /data &> /dev/null

check (){

if [ $UID -ne 0 ]; then
  action "当前用户不是root,安装失败" false
  exit 1
fi

cd  $SRC_DIR
if [ !  -e $MYSQL ];then
        $COLOR"缺少${MYSQL}文件"$END
		$COLOR"请将相关软件放在${SRC_DIR}目录下"$END
        exit
elif [ -e /usr/local/mysql ];then
        action "数据库已存在，安装失败" false
        exit
else
	return
fi
} 

    $COLOR"开始安装MySQL数据库..."$END
	yum  -y -q install libaio numactl-libs   libaio &> /dev/null
    cd $SRC_DIR
    tar xf $MYSQL -C /usr/local/
    MYSQL_DIR=`echo $MYSQL| sed -nr 's/^(.*[0-9]).*/\1/p'`
    ln -s  /usr/local/$MYSQL_DIR /usr/local/mysql
    chown -R  root.root /usr/local/mysql/
    id mysql &> /dev/null || { useradd -s /sbin/nologin -r  mysql ; action "创建mysql用户"; }
        
    echo 'PATH=/usr/local/mysql/bin/:$PATH' > /etc/profile.d/mysql.sh
    .  /etc/profile.d/mysql.sh
	ln -s /usr/local/mysql/bin/* /usr/bin/ &> /dev/null
    cat > /etc/my.cnf <<-EOF
[mysqld]
server-id=1
log-bin
datadir=/data/mysql
socket=/data/mysql/mysql.sock                                                                                                   
log-error=/data/mysql/mysql.log
pid-file=/data/mysql/mysql.pid
[client]
socket=/data/mysql/mysql.sock
EOF
    mysqld --initialize --user=mysql --datadir=/data/mysql 
    cp /usr/local/mysql/support-files/mysql.server  /etc/init.d/mysqld
    chkconfig --add mysqld
    chkconfig mysqld on
    service mysqld start
    [ $? -ne 0 ] && { $COLOR"数据库启动失败，退出!"$END;exit; }
    MYSQL_OLDPASSWORD=`awk '/A temporary password/{print $NF}' /data/mysql/mysql.log`
    mysqladmin  -uroot -p$MYSQL_OLDPASSWORD password $MYSQL_ROOT_PASSWORD &>/dev/null
    action "数据库安装完成" 

VERSION=`cat /etc/os-release | awk -F"[ \"]"   NR==5'{print $2}'`

if [ VERSION = 8 ];then

   ln -s /usr/lib64/libtinfo.so.6.1 /usr/lib64/libtinfo.so.5 &> /dev/null
    exit
else
    exit
fi
check


install_mysql

#fi

}

install_php(){
PACK='php-7.4.7.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'
VERSION=`cat /etc/os-release | awk -F"[ \"]"   NR==5'{print $2}'`

if [ $VERSION = 8 ];then
YUM_PACK8='wget autoconf automake libtool libxml2-devel sqlite-devel oniguruma'
    $COLOR"检测到系统为centos8，开始安装依赖！！"$END
yum install -y $YUM_PACK8 &> /dev/null
    $COLOR"开始下载依赖包"$END
wget https://codeload.github.com/kkos/oniguruma/tar.gz/v6.9.4 -O oniguruma-6.9.4.tar.gz 
    $COLOR"开始安装依赖"$END    
tar -zxf oniguruma-6.9.4.tar.gz 
cd oniguruma-6.9.4/
./autogen.sh && ./configure --prefix=/usr &> /dev/null
make -s && make install -s &> /dev/null
    $COLOR"安装完成！"$END
else
    $COLOR"开始安装！"$END

fi
if [ -f $DIR$PACK ];then
    ins_php
else
    $COLOR"源码包不存在！开始下载！"$END
    yum -y install wget &> /dev/null
    wget --no-check-certificate -P $DIR http://www.php.net/distributions/$PACK
if [ $? -eq 0 ];then
$COLOR"下载成功！！"$END
    ins_php
else
$COLOR"下载失败，请检查网络配置！！"$END
exit
fi
fi
}


ins_php() {
YUM_PACK='libxml2-devel libxml2 sqlite sqlite-devel libcurl-devel sqlite-devel oniguruma oniguruma-devel libicu-devel bzip2-devel ntp make openssl openssl-devel pcre pcre-devel libpng libpng-devel libjpeg-6b libjpeg-devel-6b freetype freetype-devel gd gd-devel zlib zlib-devel gcc gcc-c++ libXpm libXpm-devel ncurses ncurses-devel libmcrypt libmcrypt-devel libxml2 libxml2-devel imake autoconf automake screen sysstat compat-libstdc++-33 curl curl-deve postgresql-devel libtidy  libtidy-devel'
PACK='php-7.4.7.tar.gz'
DIR='php-7.4.7'
#CPU=`lscpu | awk '/^CPU\(s)/{print $2}'`
COLOR='echo -e \E[01;31m'
END='\E[0m'
USER='php'
SRC_DIR='/usr/local/src/'



num=$(rpm -qa|grep -c php)
if [ $num -gt 0 ];then
   $COLOR "$USER组件已经全部安装！"$END
   exit
else
   $COLOR "$USER开始安装！"$END
   #wget http://cn2.php.net/distributions/$PACK

if [ -f $SRC_DIR$PACK ];then
   $COLOR "$USER源码包存在，开始解压.."$END
   cd $SRC_DIR && tar xf $PACK
   mkdir /apps &> /dev/null
   $COLOR "开始安装依赖"$END
   yum -y install $YUM_PACK &> /dev/null
   $COLOR "开始编译安装$USER"$END
   cd $DIR
   ./configure --prefix=/apps/php --enable-mysqlnd --with-mysqli=mysqlnd --with-pdo-mysql=mysqlnd --with-openssl --with-zlib --with-config-file-path=/etc --with-config-file-scan-dir=/etc/php.d --enable-mbstring --enable-xml --enable-sockets --enable-fpm --enable-maintainer-zts --disable-fileinfo &> /dev/null
   
   make -s &> /dev/null
   make install -s &> /dev/null
   $COLOR "开始创建软连接"$END
   ln -s /apps/php/sbin/php-fpm /usr/sbin/ &> /dev/null
    
   $COLOR "准备配置文件中..." $END
   cp php.ini-production /etc/php.ini &> /dev/null

   cp sapi/fpm/php-fpm.service /usr/lib/systemd/system/ &> /dev/null

   cd /apps/php/etc

   cp php-fpm.conf.default php-fpm.conf &> /dev/null

   cd /apps/php/etc/php-fpm.d/

   cp www.conf.default www.conf &> /dev/null

   sed -ri.bak "/^user.*/c user = nginx" /apps/php/etc/php-fpm.d/www.conf

   sed -ri.bak "/^group.*/c group = nginx" /apps/php/etc/php-fpm.d/www.conf

   mkdir /etc/php.d/ &> /dev/null

cat >> /etc/php.d/opcache.ini << EOF
[opcache]
zend_extension=opcache.so
opcache.enable=1
EOF
systemctl daemon-reload &> /dev/null

systemctl enable --now php-fpm.service &> /dev/null


sleep 5

ss -ntlp|grep -wq 9000
if [ $? -eq 0 ];then
    $COLOR "$USER服务启动成功"$END
    exit
 else
    $COLOR "$USER服务启动失败!!!"$END
    exit
fi

else 

    $COLOR "$USER源码包不存在！正在退出"$END
    exit

fi
fi
}

install_nginx(){
PACK='nginx-1.18.0.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'


if [ -f $DIR$PACK ];then
    ins_nginx
else
    $COLOR"源码包不存在！开始下载！"$END
    wget -P $DIR https://nginx.org/download/$PACK
if [ $? -eq 0 ];then
    $COLOR"下载成功！！"$END    
    ins_nginx
else
    $COLOR"源码下载失败!!!"$END
    exit
fi
fi
}

ins_nginx() {
DIR='/usr/local/src/'
PACK='nginx-1.18.0.tar.gz'
DIR='nginx-1.18.0'
USER='nginx'
COLOR='echo -e \E[01;31m'
END='\E[0m'
YUM_PACK='gcc pcre-devel openssl-devel'
SRC_DIR='/usr/local/src/'

if [ -f $SRC_DIR$PACK ];then
        $COLOR "$USER源码包存在,开始解压..."$END
        cd $SRC_DIR && tar xf $PACK
        mkdir /apps &> /dev/null
        $COLOR "开始安装$USER编译所需环境"$END
        yum -y install $YUM_PACK > /dev/null
        $COLOR "开始创建$USER用户"$END
        grep -q $USER /etc/passwd
        if [ $? -eq 0 ];then
        $COLOR " $USER用户已经存在！退出中！"$END
        exit
        else
        useradd $USER -s /sbin/nologin -u 2000 &> /dev/null
        fi
        $COLOR "开始安装$USER"$END
        cd $DIR 
        ./configure --prefix=/apps/nginx --user=nginx --group=nginx --with-http_ssl_module --with-http_v2_module --with-http_realip_module --with-http_stub_status_module --with-http_gzip_static_module --with-pcre --with-stream --with-stream_ssl_module --with-stream_realip_module &> /dev/null
        make -s &> /dev/null 
        make install -s &> /dev/null
        $COLOR "开始修改$USER配置文件"$END
        sed -i '45 s/index.html/index.php/' /apps/nginx/conf/nginx.conf
        sed -i '65,71 s/#//' /apps/nginx/conf/nginx.conf
        sed -i '69 s/\/scripts/$document_root/' /apps/nginx/conf/nginx.conf
        $COLOR "创建测试页面"$END
        echo "<?php phpinfo(); ?>" > /apps/nginx/html/index.php
        $COLOR "开启$USER索引"$END
        sed -ri "/octet-stream;/a \         autoindex on;" /apps/nginx/conf/nginx.conf


    /apps/$USER/sbin/$USER > /dev/null
    ss -ntlp|grep -wq 80
    if [ $? -eq 0 ];then
        $COLOR "$USER服务启动成功"$END
        ln -s /apps/$USER/sbin/$USER /usr/sbin/ &> /dev/null
        exit
    else
        $COLOR "$USER服务启动失败!!!"$END
        exit
    fi

else
   $COLOR "$USER源码包不存在,请检查!!"$END
   sleep 3
   fi


#fi

}


install_memcached(){
PACK='memcached-1.6.6.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'

if [ -f $DIR$PACK ];then
    ins_memcached
else
    $COLOR"源码包不存在！开始下载！"$END
    yum -y install wget &> /dev/null
    wget -P $DIR http://memcached.org/files/$PACK
if [ $? -eq 0 ];then
   $COLOR"下载成功！！"$END
   ins_memcached
else
   $COLOR"下载失败，请检查网络配置！！"$END
   exit
fi
fi
}


ins_memcached(){
TOM='memcached-1.6.6.tar.gz'
DIR='memcached-1.6.6'
COLOR='echo -e \E[01;31m'
END='\E[0m'
MUSER='memcached'
YUM_PACK='gcc libevent-devel'
SRC_DIR='/usr/local/src/'


if [ -f $SRC_DIR$TOM ];then

   
$COLOR "$MUSER 源码包存在!开始安装"
    mkdir /apps &> /dev/null

$COLOR "开始安装依赖"$END
yum -y install $YUM_PACK  > /dev/null

$COLOR "开始解压"$END
cd $SRC_DIR && tar xf $TOM

cd $DIR/

$COLOR "编译安装开始"$END

sleep 2

./configure --prefix=/apps/memcached --enable-threads &> /dev/null

make -s &> /dev/null
make install -s &> /dev/null

grep -q $MUSER /etc/passwd

if [ $? -eq 0 ];then
   $COLOR " $MUSER 用户已经存在！退出中！"$END
   exit
else
   useradd -r -s /sbin/nologin $MUSER &> /dev/null
fi




$COLOR "准备配置文件"$END

cat >> /etc/sysconfig/memcached <<EOF
PORT="11211"
USER="memcached"
MAXCONN="1024"
CACHESIZE="64"
OPTIONS=""
#OPTIONS="-l 127.0.0.1,::1"
EOF



$COLOR "开始创建配置文件"$END

#memcached -u memcached -m 2048 -c 65536 -d


cat >> /lib/systemd/system/memcached.service << EOF
"[Unit]
Description=memcached daemon
Before=httpd.service
After=network.target

[Service]
EnvironmentFile=/etc/sysconfig/memcached
ExecStart=/apps/memcached/bin/memcached -p \${PORT} -u \${USER} -m \${CACHESIZE} -c \${MAXCONN} \$OPTIONS
PrivateTmp=true

[Install]
WantedBy=multi-user.target"
EOF

$COLOR "开始启动服务"$END
sleep 3

systemctl daemon-reload > /dev/null


$COLOR "开始创建软连接"$END
ln -s /apps/$MUSER/bin/$MUSER /usr/sbin/ &> /dev/null

$COLOR "启动$MUSER 中！"$END
#/apps/$USER/bin/$USER -d -u root -m 512 127.0.0.1 -p 11211 &> /dev/null
systemctl start $MUSER


sleep 5

ss -ntl|grep -wq 11211
if [ $? -eq 0 ];then   
   $COLOR "$MUSER 服务启动成功"$END
   exit
else
   $COLOR "$MUSER 服务启动失败"$END
   exit      
fi

else
   $COLOR "$MUSER 源码包不存在！正在退出！"$END
   exit
  

fi

#fi


}


install_jdk(){
JAVA_JDK='OpenJDK8U-jdk_x64_linux_openj9_8u292b10_openj9-0.26.0.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'

if [ -f $DIR$JAVA_JDK ];then
    ins_jdk
else
    $COLOR "jdk不存在!开始下载！"$END
    yum -y install wget &> /dev/null
    wget -P $DIR https://mirrors.tuna.tsinghua.edu.cn/AdoptOpenJDK/8/jdk/x64/linux/$JAVA_JDK
if [ $? -eq 0 ];then
    $COLOR"下载成功！！"$END
    ins_jdk
    else
    $COLOR"下载失败，请检查网络配置！！"$END
exit
fi
   
fi

}




ins_jdk() {
#JAVA_JDK=OpenJDK8U-jdk_x64_linux_hotspot_8u292b10.tar.gz
JAVA_JDK='OpenJDK8U-jdk_x64_linux_openj9_8u292b10_openj9-0.26.0.tar.gz'
JAVADIR='jdk8u292-b10'
#JAVA_JDK='jdk-8u241-linux-x64.tar.gz'
#JAVADIR='jdk1.8.0_241'
COLOR='echo -e \E[01;31m'
END='\E[0m'
USER='java'
JAVA_DIR='/usr/local/jdk'
DIR='/usr/local/src/'

#wget https://mirrors.tuna.tsinghua.edu.cn/AdoptOpenJDK/8/jdk/x64/linux/$JAVA_JDK

#https://mirrors.tuna.tsinghua.edu.cn/apache/tomcat/tomcat-10/v10.0.7/bin/apache-tomcat-10.0.7.tar.gz

#wget https://mirrors.bfsu.edu.cn/apache/tomcat/tomcat-8/v8.5.66/bin/$TOM_PACK

if [ -f $DIR$JAVA_JDK ];then
   $COLOR "jdk存在，开始解压!"$END
   cd $DIR && tar xf $JAVA_JDK
   $COLOR "开始部署jdk"$END
   mv $JAVADIR/ /usr/local/ &> /dev/null
   $COLOR "开始创建软连接"$END
   ln -s /usr/local/$JAVADIR/ /usr/local/jdk &> /dev/null
   $COLOR "配置jdk变量"$EHD
cat > /etc/profile.d/jdk.sh <<EOF
export JAVA_HOME=$JAVA_DIR
export JRE_HOME=\$JAVA_HOME/jre
export CLASSPATH=\$JAVA_HOME/lib/:\$JRE_HOME/lib/
export PATH=\$PATH:\$JAVA_HOME/bin
EOF
. /etc/profile.d/jdk.sh

   #sed -ri.bak '/pathmunge/a \export JAVA_HOME=/usr/local/jdk8u292-b10\nexport PATH=$JAVA_HOME/bin:$PATH' /etc/profile
   #source /etc/profile
   $COLOR "启动java中!"$END
   java -version && $COLOR "JDK 安装完成,建议退出让变量生效！" $END || { $COLOR "JDK 安装失败" $END false ; exit; }
   exit
else
   $COLOR "jdk不存在!请检查源码包是否存在！"$END
   exit
fi


}

install_tomcat(){
#TOM_PACK='apache-tomcat-10.0.7.tar.gz'
TOM_PACK='apache-tomcat-8.5.68.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'

java -version &> /dev/null
if [ $? -eq 0 ];then
   $COLOR"检测到java存在！开始安装！"$END
else
   $COLOR"java不存在!!请先部署jdk！"$END
   exit
fi


if [ -f $DIR$TOM_PACK ];then
    ins_tomcat
else
    $COLOR"源码包不存在！开始下载！"$END
    yum -y install wget &> /dev/null
    wget -P $DIR https://mirrors.tuna.tsinghua.edu.cn/apache/tomcat/tomcat-8/v8.5.68/bin/$TOM_PACK
    #wget https://mirrors.bfsu.edu.cn/apache/tomcat/tomcat-10/v10.0.7/bin/$TOM_PACK
    #wget https://mirrors.tuna.tsinghua.edu.cn/apache/tomcat/tomcat-10/v10.0.7/bin/$TOM_PACK
if [ $? -eq 0 ];then
   $COLOR"下载成功！！"$END
   ins_tomcat
else
   $COLOR"下载失败，请检查网络配置！！"$END
   exit
fi


fi

}

ins_tomcat(){
DIR='/apps'
TOM_PACK='apache-tomcat-8.5.68.tar.gz'
TOMDIR='apache-tomcat-8.5.68'
#TOM_PACK='apache-tomcat-10.0.7.tar.gz'
#TOMDIR='apache-tomcat-10.0.7'
TOMUSER='tomcat'
COLOR='echo -e \E[01;31m'
END='\E[0m'
SRC_DIR='/usr/local/src/'




if [ -f $SRC_DIR$TOM_PACK ];then
   $COLOR "TOMCAT源码包存在，开始解压!"$END
         mkdir /apps &> /dev/null
         cd $SRC_DIR && tar xf $TOM_PACK &> /dev/null
   $COLOR "开始部署tomcat"$END
         useradd -r -s /sbin/nologin $TOMUSER
         mkdir $DIR &> /dev/null
         mv $TOMDIR $DIR/ &> /dev/null
         ln -s $DIR/$TOMDIR/ /$DIR/$TOMUSER
   
   $COLOR "创建TOMCAT环境"$END
         source /etc/profile
         #useradd -r -s /sbin/nologin $TOMUSER
         chown -R tomcat.tomcat $DIR/$TOMUSER/
         

cat >> $DIR/$TOMUSER/conf/$TOMUSER.conf <<EOF
JAVA_HOME=/usr/local/jdk
EOF


cat >> /lib/systemd/system/tomcat.service <<EOF
[Unit]
Description=Tomcat
#After=syslog.target network.target remote-fs.target nss-lookup.target
After=syslog.target network.target

[Service]
Type=forking
EnvironmentFile=/apps/tomcat/conf/tomcat.conf
ExecStart=/apps/tomcat/bin/startup.sh
ExecStop=/apps/tomcat/bin/shutdown.sh
PrivateTmp=true
User=tomcat
Group=tomcat

[Install]
WantedBy=multi-user.target
EOF







   $COLOR "启动$TOMUSER"$END
    #/apps/tomcat/bin/startup.sh > /dev/null
    systemctl daemon-reload
    systemctl start $TOMUSER
    



sleep 5
ss -ntlp|grep -wq 8080
if [ $? -eq 0 ];then
   $COLOR "tomcat启动成功!"$END
   exit
else
   $COLOR "tomcat启动失败!"$END
   exit
fi

else

  $COLOR "TOMCAT源码包不存在!请检查源码包是否存在!"$END
exit
fi

}


yum_install_docker(){

num=$(rpm -qa|grep -c docker)
if [ $num -gt 0 ];then
   $COLOR "docker已经安装！"$END
   exit
else

$COLOR "开始安装依赖"$END

yum install -y yum-utils device-mapper-persistent-data lvm2 &> /dev/null

$COLOR "开始设置仓库"$END

yum-config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo &> /dev/null

$COLOR "安装docker中.."$END

yum install -y docker-ce docker-ce-cli containerd.io &> /dev/null

$COLOR "启动docker中"$END

systemctl start docker

docker -v && $COLOR "docker 安装完成" $END || { $COLOR "docker 安装失败" $END false ; exit; }
exit

fi


}

install_tengine(){
PACK='tengine-2.3.2.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'

$COLOR "注意！！该软件在centos8上存在问题！请谨慎安装！"$END

sleep 10


if [ -f $DIR$PACK ];then
    ins_tengine
else
    $COLOR "源码包不存在！开始下载tengine源码包"$END 
    yum -y install wget &> /dev/null
    wget -P $DIR http://tengine.taobao.org/download/$PACK
if [ $? -eq 0 ];then
    $COLOR"下载成功！！"$END
    ins_tengine
else
    $COLOR"下载失败，请检查网络配置！！"$END
    exit
fi 


fi
}


ins_tengine(){
VERSION='tengine-2.3.2'
PACK='tengine-2.3.2.tar.gz'
DIR='/usr/local/src'
USER='nginx'
COLOR='echo -e \E[01;31m'
END='\E[0m'
YUM_PACK='gcc pcre-devel openssl-devel'
SRC_DIR='/usr/local/src/'


#$COLOR "开始下载tengine源码包"$END

#wget http://tengine.taobao.org/download/$PACK


if [ -f $SRC_DIR$PACK ];then
   
   mkdir /apps &> /dev/null
   sleep 20
   $COLOR "tengine源码包存在,开始解压.."$END
   $COLOR "开始创建nginx用户"$END
   grep -q $USER /etc/passwd
if [ $? -eq 0 ];then
   $COLOR " $USER 用户已经存在！退出中！"$END
   exit
else
   useradd $USER -s /sbin/nologin -u 2000 &> /dev/null
fi
   cd $SRC_DIR && tar xf $PACK
   $COLOR "开始安装依赖"$END
   yum -y install $YUM_PACK &> /dev/null
   $COLOR "开始编译安装$PACK"$END
   cd $VERSION 
   ./configure --prefix=/apps/tengine-2.3.2 --user=nginx --group=nginx --with-http_ssl_module --with-http_v2_module --with-http_realip_module --with-http_stub_status_module --with-http_gzip_static_module --with-pcre --with-stream --with-stream_ssl_module --with-stream_realip_module &> /dev/null
   make -s &> /dev/null
   make install -s &> /dev/null
   $COLOR "开始创建软连接"$END
   ln -s /apps/$VERSION/sbin/* /usr/sbin/ &> /dev/null
   $COLOR "正在启动tengine!"$END
   `nginx`
   
sleep 3

ss -ntlp|grep -wq 80
if [ $? -eq 0 ];then
   $COLOR "tengine服务启动成功"$END
   exit
else
   $COLOR "tengine服务启动失败"$END
   exit
fi
else
   $COLOR "$VERSION 源码包不存在！正在退出！"$END
   exit

fi

}

install_openresty() {
PACK='openresty-1.17.8.2.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'

if [ -f $DIR$PACK ];then
    ins_openresty
else
    $COLOR "源码包不存在！开始下载源码包!"$END
    yum -y install wget &> /dev/null
    wget -P $DIR https://openresty.org/download/$PACK
if [ $? -eq 0 ];then
    $COLOR"下载成功！！"$END
    ins_openresty
else
    $COLOR"下载失败，请检查网络配置！！"$END
  exit
fi
fi
}

ins_openresty(){
VERSION='openresty-1.17.8.2'
PACK='openresty-1.17.8.2.tar.gz'
DIR='/usr/local/src/'
USER='nginx'
COLOR='echo -e \E[01;31m'
END='\E[0m'
YUM_PACK='gcc pcre-devel openssl-devel'

#$COLOR "开始下载源码包"$END

#if [ ! -d /root/$PACK/ ];then

#wget https://openresty.org/download/$PACK

#else

if [ -f $DIR$PACK ];then
   $COLOR "源码包存在,开始解压.."$END
   mkdir /apps &> /dev/null
   $COLOR "开始创建nginx用户"$END
   grep -q $USER /etc/passwd
if [ $? -eq 0 ];then
   $COLOR " $USER 用户已经存在！退出中！"$END
   exit
else
   useradd $USER -s /sbin/nologin -u 2000 &> /dev/null
fi

   cd $DIR && tar xf $PACK
   $COLOR "开始安装依赖"$END
   yum -y install $YUM_PACK &> /dev/null
   $COLOR "开始编译安装$PACK"$END
   cd $VERSION
   ./configure  --prefix=/apps/openresty --user=nginx --group=nginx --with-http_ssl_module --with-http_v2_module --with-http_realip_module --with-http_stub_status_module --with-http_gzip_static_module --with-pcre --with-stream --with-stream_ssl_module --with-stream_realip_module &> /dev/null
   make -s &> /dev/null
   make install -s &> /dev/null
   $COLOR "开始创建软连接"$END
   ln -s /apps/openresty/nginx/sbin/nginx /usr/bin/ &> /dev/null
   sleep 2
   $COLOR "正在启动openresty!"$END
   nginx
   sleep 3

ss -ntlp|grep -wq 80
if [ $? -eq 0 ];then
   $COLOR "openresty服务启动成功"$END
   exit
else
   $COLOR "openresty服务启动失败"$END
   exit      
fi

else
   $COLOR "$VERSION 源码包不存在！正在退出！"$END
   exit
fi
#fi

}

install_keepalived(){
PACK='keepalived-2.0.20.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'

if [ -f $DIR$PACK ];then
    ins_keepalived
else
    $COLOR "源码包不存在,开始下载！"$END
    yum -y install wget &> /dev/null
    wget -P $DIR https://keepalived.org/software/$PACK
if [ $? -eq 0 ];then
    $COLOR"下载成功！！"$END
    ins_keepalived
else
    $COLOR"下载失败，请检查网络配置！！"$END
    exit
fi  

fi
}

ins_keepalived() {
VERSION='keepalived-2.0.20'
PACK='keepalived-2.0.20.tar.gz'
#DIR='/usr/local/src'
COLOR='echo -e \E[01;31m'
END='\E[0m'
YUM_PACK='gcc curl openssl-devel libnl3-devel net-snmp-devel'
VER=`cat /etc/os-release | awk -F"[ \"]"   NR==5'{print $2}'`
USER='keepalived'
DIR='/usr/local/src/'

#$COLOR "开始下载源码包"$END

#wget https://keepalived.org/software/$PACK

if [ -f $DIR$PACK ];then
   $COLOR "$USER 源码包存在,开始解压.."$END
   mkdir /apps &> /dev/null
   cd $DIR && tar xf $PACK
   cd $VERSION
   $COLOR "开始安装依赖"
   yum install -y $YUM_PACK &> /dev/null
   $COLOR "开始编译安装 $USER "$END
   ./configure --prefix=/apps/keepalived --disable-fwmark &> /dev/null
   make -s &> /dev/null
   make install -s &> /dev/null
   $COLOR "开始准备配置文件 ！"$END
   mkdir /etc/$USER/conf.d/ -p &> /dev/null
   mv /etc/$USER/$USER.conf /etc/$USER/$USER.conf.bak &> /dev/null
cat >> /etc/$USER/$USER.conf << EOF
! Configuration File for keepalived
global_defs {
 notification_email {
 root@localhost
 }
 notification_email_from kaadmin@localhost
 smtp_server 127.0.0.1
 smtp_connect_timeout 30
 router_id ka1.1amyo.org
 vrrp_mcast_group4 224.0.100.100
}
}
vrrp_instance httpd {
 state BACKUP
 interface eth0
 virtual_router_id 66
 priority 100
 advert_int 1
 nopreempt
 authentication {
 auth_type PASS
 auth_pass 123456
 }
 virtual_ipaddress {
 10.0.0.10/24 dev eth0 label eth0:1
 }
#track_interface {
# eth0
# }
# notify_master "/etc/keepalived/notify.sh master"
# notify_backup "/etc/keepalived/notify.sh backup"
# notify_fault "/etc/keepalived/notify.sh fault"
# track_script {
# check_haproxy
# }
}
include /etc/keepalived/conf.d/*.conf 
EOF
   $COLOR "开始启动 $USER ！"$END
#if [ $VER = 7 ];then
   #mkdir /etc/$USER
   #cp /apps/$USER/etc/$USER/$USER.conf /etc/$USER &> /dev/null
   systemctl enable --now $USER.service &> /dev/null
#else
#   systemctl start $USER &> /dev/null
#fi
   $COLOR "$USER启动成功 ！"$END
   exit

else
   $COLOR "源码包不存在！退出！"$END
   exit
fi

}


install_lua(){
PACK='lua-5.3.5.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'

if [ -f $DIR$PACK ];then
    ins_lua
else
    $COLOR"源码包不存在！开始下载！"$END
    yum -y install wget &> /dev/null
    wget -P $DIR http://www.lua.org/ftp/$PACK
if [ $? -eq 0 ];then
    $COLOR"下载成功！！"$END
    ins_lua
else
    $COLOR"下载失败，请检查网络配置！！"$END
    exit
fi
    
fi
}

ins_lua(){
YUM_PACK='libtermcap-devel ncurses-devel libevent-devel readline-devel'
PACK='lua-5.3.5.tar.gz'
DIR='lua-5.3.5'
#CPU=`lscpu | awk '/^CPU\(s)/{print $2}'`
COLOR='echo -e \E[01;31m'
END='\E[0m'
USER='lua'
SRC_DIR='/usr/local/src/'

if [ -f $SRC_DIR$PACK ];then
    $COLOR "$USER 源码包存在，开始解压.."$END
    cd $SRC_DIR && tar xf $PACK
    $COLOR "开始安装依赖"$END
    yum -y install $YUM_PACK &> /dev/null
    $COLOR "开始安装$USER"$END
    cd $DIR
    make linux test &> /dev/null
    cd $SRC_DIR$DIR
    src/lua -v &&  $COLOR "LUA安装完成" $END || { $COLOR "LUA安装失败" $END false ; exit; } 
    exit
else
   $COLOR "$USER 源码包不存在！正在退出"$END
   exit
   exit
fi
}


install_HAProxy(){
PACK='haproxy-1.9.16.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'


if [ -f $DIR$PACK ];then
    ins_HAProxy
else
    $COLOR"源码包不存在！开始下载！"
    yum -y install wget &> /dev/null
    wget -P $DIR https://www.haproxy.org/download/1.9/src/$PACK
if [ $? -eq 0 ];then
    $COLOR"下载成功！！"$END
   ins_HAProxy
else
    $COLOR"下载失败，请检查网络配置！！"$END
   exit
fi
  
fi
}


ins_HAProxy(){
PACK='haproxy-1.9.16.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='haproxy-1.9.16'
USER='haproxy'
YUM_PACK='gcc gcc-c++ glibc glibc-devel pcre pcre-devel openssl openssl-devel systemd-devel'
LUA_DIR='lua-5.3.5'
SRC_DIR='/usr/local/src/'

if [ -f $SRC_DIR$PACK ];then
   $COLOR"$USER 源码包存在,开始解压.."$END
   cd $SRC_DIR && tar xf $PACK
   mkdir /apps &> /dev/null
   $COLOR"开始安装依赖"$END
   yum -y install $YUM_PACK &> /dev/null
#   $COLOR"正在配置lua环境"$END
   useradd -s /sbin/nologin $USER &> /dev/null
#if [ -f $SRC_DIR$LUA_DIR ];then
#       $COLOR"检测到$LUA_DIR，开始安装"$END
       cp -a $DIR/src/ /usr/local/lua/ &> /dev/null
  
  $COLOR"开始编译安装 $USER "$END
   cd $DIR
   make ARCH=x86_64 TARGET=linux2628 USE_PCRE=1 USE_OPENSSL=1 USE_ZLIB=1 USE_SYSTEMD=1 USE_CPU_AFFINITY=1 PREFIX=/apps/haproxy -s &> /dev/null
   make install PREFIX=/apps/haproxy -s &> /dev/null
   $COLOR"开始创建$USER 软连接"$END
   ln -s /apps/$USER/sbin/$USER /usr/sbin/ &> /dev/null
   $COLOR"开始创建$USER 配置文件"$END
   mkdir /etc/$USER/conf.d/ -p &> /dev/null
cat >> /usr/lib/systemd/system/haproxy.service << EOF
[Unit]
Description=HAProxy Load Balancer
After=syslog.target network.target

[Service]
ExecStartPre=/usr/sbin/haproxy -f /etc/haproxy/haproxy.cfg -f /etc/haproxy/conf.d/ -c -q
ExecStart=/usr/sbin/haproxy -Ws -f /etc/haproxy/haproxy.cfg -f /etc/haproxy/conf.d/ -p /var/lib/haproxy/haproxy.pid
ExecReload=/bin/kill -USR2 \$MAINPID
LimitNOFILE=100000

[Install]
WantedBy=multi-user.target

EOF

mkdir /etc/$USER &> /dev/null

cat >> /etc/$USER/$USER.cfg << EOF
global
maxconn 100000
chroot /apps/haproxy
stats socket /var/lib/haproxy/haproxy.sock mode 600 level admin
#uid 99
#gid 99
user haproxy
group haproxy
daemon

#nbproc 4
#cpu-map 1 0
#cpu-map 2 1
#cpu-map 3 2
#cpu-map 4 3
pidfile /var/lib/haproxy/haproxy.pid
log 127.0.0.1 local2 info

defaults
option http-keep-alive
option forwardfor
maxconn 100000
mode http
timeout connect 300000ms
timeout client 300000ms
timeout server 300000ms


listen stats
mode http
bind 0.0.0.0:9999
stats enable
log global
#stats refresh 10
stats realm HAProxy\ 
stats uri /status
stats auth admin:888888



#listen web_port
#bind 192.168.7.101:80
#mode http
#log global
#server web1 127.0.0.1:8080 check inter 3000 fall 2 rise5
EOF

mkdir /var/lib/$USER &> /dev/null

chown $USER.$USER /var/lib/$USER/ -R &> /dev/null

systemctl start $USER &> /dev/null

sleep 5

   $COLOR"启动$USER 中！"$END

ss -ntlp|grep -wq 9999
if [ $? -eq 0 ];then
   $COLOR"$USER 服务启动成功"$END
    exit
else
   $COLOR"$USER 服务启动失败"$END
    exit      
fi

#else
#   $COLOR"$LUA_DIR 不存在！最少需要5.3.5版本！正在退出！"$END
#   exit
#fi


else
   $COLOR"$USER 源码包不存在！正在退出！"$END
exit
          

fi

}

install_wordpress(){
PACK='latest-zh_CN.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'

$COLOR"该版本仅针对nginx使用！！如果是其他服务请自行修改配置！"$END

sleep 5

if [ -f /root/$PACK ];then
     ins_wordpress
else
     $COLOR "源码包不存在！，开始下载"$END
     yum -y install wget &> /dev/null
     wget https://cn.wordpress.org/$PACK
if [ $? -eq 0 ];then
     $COLOR"下载成功！！"$END
     ins_wordpress
else
     $COLOR"下载失败，请检查网络配置！！"$END
     exit
fi
     
fi
}

ins_wordpress(){
PACK='latest-zh_CN.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
USER='wordpress'
DIR='/apps/nginx/html/'





ss -ntlp|grep -wq 9000
if [ $? -eq 0 ];then
     $COLOR "正在检测php服务！请等待"$END
else
     $COLOR "未检测到php服务！退出！"$END
     exit
fi

ss -ntlp|grep -wq 80
if [ $? -eq 0 ];then
     $COLOR "正在检测web服务！请等待"$END
else
     $COLOR "未检测到web服务！退出！"$END
      exit
fi

if [ -f /root/$PACK ];then
     $COLOR "$USER 源码包存在，开始解压.."$END
     cd /root/ && tar xf $PACK
     $COLOR "正在解压到目录！"$END
     rm -rf /apps/nginx/html/*
     mv $USER/* $DIR
     cd $DIR && cp -a wp-config-sample.php wp-config.php
     chmod -R a+w wp-content
#read -p "$(echo -e '\033[1;32m请输入数据库密码:\033[0m')" MYSQL_PASS
#read -p "$(echo -e '\033[1;32m请输入数据库ip:\033[0m')" MYSQL_IP
     #mysql -uroot -p"$MYSQL_PASS" -e "create database wordpress;grant all on wordpress.* to wordpress@'''$MYSQL_IP''' identified by '$MYSQL_PASS'" &>/dev/null
     #sed -i.bak -e 's/database_name_here/wordpress/' -e 's/username_here/wordpress/' -e 's/password_here/'''$MYSQL_PASS'''/' -e 's/localhost/'''$MYSQL_IP'''/'  wp-config.php
     $COLOR"完成！！请进入网页目录下修改wp-config.php数据库信息！"$END
     exit
else
     $COLOR"$USER源码包不存在,请检查!!"$END
     exit
fi
}








#测试中
#install_lnmp(){
#COLOR='echo -e \E[01;31m'
#END='\E[0m'


#ss -ntlp|grep -wq 80
#if [ $? -eq 0 ];then
#    $COLOR "检测到web服务已存在！退出！"$END
#    exit
#else
#    $COLOR "开始安装nginx！"$END
#    install_nginx    
#fi

#ss -ntlp|grep -wq 9000
#if [ $? -eq 0 ];then
#    $COLOR "php已存在！退出！"$END
#    exit    
#else
#    $COLOR "开始安装php！"$END
#    install_php
#fi
#
#ss -ntlp|grep -wq 3306
#if [ $? -eq 0 ];then
#    $COLOR "mysql已经存在！退出！"$END
#    exit
#else
#    $COLOR "开始安装mysql！"$END
#    install_mysql
#fi
#}




install_halo(){
HALO_PACK='halo-1.4.8.jar -O halo.jar'
PACK='halo.jar'
COLOR='echo -e \E[01;31m'
END='\E[0m'

if [ -f /root/$PACK ];then
    ins_halo
else
    $COLOR"源码包不存在！开始下载！"$END
    yum -y install wget &> /dev/null
    wget https://dl.halo.run/release/$HALO_PACK

if [ $? -eq 0 ];then
    $COLOR"下载成功！！"$END
    ins_halo
else
    $COLOR"下载失败，请检查网络配置！！"$END
    exit
fi

    ins_halo
fi
}

ins_halo(){
HALO_PACK='halo.jar'
COLOR='echo -e \E[01;31m'
END='\E[0m'
JDK='java-11-openjdk'
JAR='halo-1.4.8.jar'
USER='halo'


if [ -f /root/$HALO_PACK ];then
   $COLOR"开始下载jdk依赖" 
   yum -y install $JDK &> /dev/null
   cd /root/
   $COLOR"开始配置halo环境"$END
   mkdir /root/.halo && cd /root/.halo
   mv /root/$HALO_PACK /root/.halo
   wget https://dl.halo.run/config/application-template.yaml -O /root/.halo/application.yaml &> /dev/null
   #这是官方配置文件,如果需要请去掉注释并注释掉下面的catEOF
   #wget https://dl.halo.run/config/halo.service -O /etc/systemd/system/halo.service &> /dev/null
   $COLOR"开始配置halo配置文件"$END
cat >> /etc/systemd/system/halo.service << EOF
[Unit]
Description=Halo Service
Documentation=https://halo.run
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=root
ExecStart=/usr/bin/java -server -Xms256m -Xmx256m -jar /root/.halo/halo.jar
ExecStop=/bin/kill -s QUIT $MAINPID
Restart=always
StandOutput=syslog

StandError=inherit

[Install]
WantedBy=multi-user.target
EOF
   $COLOR"开始启动halo服务！"$END
   systemctl daemon-reload &> /dev/null
   systemctl start $USER &> /dev/null

sleep 60

#这是halo的日志
#journalctl -n 20 -u halo

ss -ntlp | grep -wq 8090
if [ $? -eq 0 ];then
   $COLOR"$USER启动成功！"$END
   exit
else
   $COLOR"$USER启动失败!"$END
   exit
fi

else
   $COLOR"源码包不存在！退出！"$END
   exit
fi
}


install_redis(){
PACK='redis-5.0.8.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'
DIR='/usr/local/src/'

if [ -f $DIR$PACK ];then
    ins_redis
else
   $COLOR"源码包不存在！开始下载！"$END
   yum -y install wget &> /dev/null
   wget -P $DIR http://download.redis.io/releases/redis-5.0.8.tar.gz

if [ $? -eq 0 ];then
   $COLOR"下载成功！！"$END
   ins_redis
else
   $COLOR"下载失败，请检查网络配置！！"$END
   exit
fi

fi
}

ins_redis(){
PACK='redis-5.0.8.tar.gz'
USER='redis'
DIR='/apps/'
REDIS_DIR='redis-5.0.8'
YUM_PACK='gcc gcc-c++'
COLOR='echo -e \E[01;31m'
END='\E[0m'
SRC_DIR='/usr/local/src/'

if [ -f $SRC_DIR$PACK ];then
   $COLOR"源码包存在，开始下载依赖！"$END
   mkdir /apps &> /dev/null
   yum install -y $YUM_PACK &> /dev/null
   $COLOR"开始解压！"$END
   cd $SRC_DIR && tar xf $PACK &> /dev/null
   $COLOR"开始编译安装！"$END
   cd $REDIS_DIR &> /dev/null
   mkdir /apps/$USER/{etc,logs,data,run} -p &> /dev/null
   make install -s PREFIX=$DIR$USER &> /dev/null
   $COLOR"准备$USER 配置文件"$END
   cp -a $SRC_DIR$REDIS_DIR/$USER.conf $DIR$USER/etc/ &> /dev/null

cat >> /usr/lib/systemd/system/$USER.service << EOF
[Unit]
Description=Redis persistent key-value database
After=network.target
After=network-online.target
Wants=network-online.target

[Service]
#ExecStart=/usr/bin/redis-server /etc/redis.conf --supervised systemd
ExecStart=/apps/redis/bin/redis-server /apps/redis/etc/redis.conf --supervised systemd
ExecReload=/bin/kill -s HUP \$MAINPID
ExecStop=/bin/kill -s QUIT \$MAINPID
Type=notify
User=redis
Group=redis
RuntimeDirectory=redis
RuntimeDirectoryMode=0755

[Install]
WantedBy=multi-user.target
EOF


   $COLOR"创建$USER 用户"$END
   groupadd -g 1001 $USER && useradd -u 1001 -g 1001 $USER -s /sbin/nologin &> /dev/null
   chown $USER.$USER /apps/$USER/ -R &> /dev/null
   $COLOR"开始创建软连接"$END
   ln -s /apps/$USER/bin/$USER-* /usr/bin/ &> /dev/null
   sed -i '/^bind/c bind 0.0.0.0' /apps/redis/etc/redis.conf &> /dev/null
   $COLOR"开始启动$USER"$END
   systemctl daemon-reload &> /dev/null
   systemctl start $USER

ss -ntlp|grep -wq 6379
if [ $? -eq 0 ];then
   $COLOR"$USER安装成功!"$END
   exit
else
   $COLOR"$USER安装失败!"$END
   exit
fi

else
   $COLOR "源码包不存在！退出！"$END
   exit
fi
}


install_zabbix(){
PACK='zabbix-5.0.10.tar.gz'
COLOR='echo -e \E[01;31m'
END='\E[0m'

$COLOR "请先准备好nginx和mysql zabbix存放路径为/apps/nginx/html"$END

sleep 5

if [ -f /root/$PACK ];then
    ins_zabbix
else
    $COLOR "源码包不存在！开始下载！"$END
    yum -y install wget &> /dev/null
    wget https://cdn.zabbix.com/zabbix/sources/stable/5.0/$PACK
    ins_zabbix
fi
}


ins_zabbix(){
USER='zabbix'
PACK='zabbix-5.0.10.tar.gz'
DIR='zabbix-5.0.10'
SRC_DIR='/apps'
YUM_PACK='libevent-devel wget tar gcc gcc-c++ make net-snmp-devel libxml2-devel libcurl-devel'
COLOR='echo -e \E[01;31m'
END='\E[0m'
MYSQL_PACK='/usr/local/mysql/lib/libmysqlclient.so.20'

$COLOR "警告！！！确保主机有足够的内存最少4G内存！zabbix存放目录为/apps/nginx/html下！"$END
sleep 3


ss -ntlp|grep -wq 9000 
if [ $? -eq 0 ];then
   $COLOR "检测到已存在php！！继续执行"$END
else
   $COLOR "警告！！！未检测到php！！开始安装php！！"$END
   yum install -y epel-release yum-utils &> /dev/nul
   yum install -y http://rpms.remirepo.net/enterprise/remi-release-7.rpm &> /dev/null
   yum install -y php73-php-fpm php73-php-cli php73-php-bcmath php73-php-gd php73-php-json php73-php-mbstring php73-php-mcrypt php73-php-mysqlnd php73-php-opcache php73-php-pdo php73-php-pecl-crypto php73-php-pecl-mcrypt php73-php-pecl-geoip php73-php-pecl-swoole php73-php-recode php73-php-snmp php73-php-soap php73-php-xml &> /dev/null
   yum install -y php73-php-xml libxml2 openldap-devel libpng libpng-devel libjpeg libjpeg-devel freetype freetype-devel libXpm libXpm-devel libvpx libvpx-devel zlib zlib-devel t1lib t1lib-devel iconv iconv-devel libxml2 libxml2-devel bcmath  libmcrypt libmcrypt-devel gcc libcurl-devel gd gd-devel openssl openssl-devel &> /dev/null 
    yum install -y libevent-devel wget tar gcc gcc-c++ make net-snmp-devel libxml2-devel libcurl-devel &> /dev/null
   systemctl restart php73-php-fpm
fi 

ss -ntlp|grep -wq 80
if [ $? -eq 0 ];then
   $COLOR "检测到web应用存在！继续执行。。"$END
else
   $COLOR "警告！！！未检测到web应用！请检查！！"$END
   sleep 5
   exit 
fi



ss -ntlp | grep -wq 3306
if [ $? -eq 0 ];then



if [ -f /root/$PACK ];then
   $COLOR "源码包存在，开始解压"$END
   cd /root/ && tar xf $PACK
   $COLOR "开始下载$USER所需依赖"$END
   mkdir /apps &> /dev/null
  useradd -s /sbin/nologin $USER &> /dev/null
   $COLOR "开始编译安装$USER"$END
   cd /root/$DIR
   ./configure --prefix=$SRC_DIR/$USER --enable-server --enable-agent --with-mysql=/usr/local/mysql/bin/mysql_config --with-net-snmp --with-libcurl --with-libxml2 
   make -s &> /dev/null
   make install -s &> /dev/null
   $COLOR "开始准备$USER环境"$END
   ln -s $SRC_DIR/$USER/sbin/* /usr/sbin/ &> /dev/null
MYSQL_PACK='/usr/local/mysql/lib/libmysqlclient.so.20'
if [ -f $MYSQL_PACK ];then
   ln -s /usr/local/mysql/lib/libmysqlclient.so.20  /usr/lib64/ &> /dev/null
else
   $COLOR "警告！！！mysql连接文件不存在！！$USER可能无法启动！"$END
   sleep 10
fi
   $COLOR "开始准备$USER数据库"$END
read -p "$(echo -e '\033[1;32m请输入mysql密码:\033[0m')" PASS
   mysql -uroot -p$PASS -e "create database zabbix character set utf8 collate utf8_bin;" &> /dev/null
   mysql -uroot -p$PASS -e "grant all privileges on zabbix.* to zabbix@'127.0.0.1' identified by 'zabbixpwd';" &> /dev/null
   mysql -uroot -p$PASS -e "flush privileges;" &> /dev/null
   mysql -uroot -p$PASS -e "set names utf8;" &> /dev/null
   mysql -uroot -p$PASS zabbix -e "source /root/$DIR/database/mysql/schema.sql;" 
   mysql -uroot -p$PASS zabbix -e "source /root/$DIR/database/mysql/images.sql;"
   mysql -uroot -p$PASS zabbix -e "source /root/$DIR/database/mysql/data.sql;"
   $COLOR "开始准备$USER配置文件"$END
   mv $SRC_DIR/$USER/etc/zabbix_server.conf $SRC_DIR/$USER/etc/zabbix_server.conf.bak
   $COLOR "开始启动$USER"$END
   mkdir $SRC_DIR/nginx/html/$USER
   chown $USER:$USER -R $SRC_DIR/$USER
   cp -a /root/$DIR/ui/* $SRC_DIR/nginx/html/$USER/
   touch  /apps/zabbix/etc/zabbix_server.conf 
cat > /apps/zabbix/etc/zabbix_server.conf <<EOF
LogFile=/tmp/zabbix_server.log
DBHost=127.0.0.1
DBName=zabbix
DBUser=$USER
DBPassword=zabbixpwd
EOF

touch  /apps/nginx/html/zabbix/conf/zabbix.conf.php
cat > /apps/nginx/html/zabbix/conf/zabbix.conf.php <<EOF
<?php
// Zabbix GUI configuration file.
global \$DB;

\$DB['TYPE']     = 'MYSQL';
\$DB['SERVER']   = '127.0.0.1';
\$DB['PORT']     = '3306';
\$DB['DATABASE'] = 'zabbix';
\$DB['USER']     = 'zabbix';
\$DB['PASSWORD'] = 'zabbixpwd';

// Schema name. Used for IBM DB2 and PostgreSQL.
\$DB['SCHEMA'] = '';

\$ZBX_SERVER      = 'localhost';
\$ZBX_SERVER_PORT = '10051';
\$ZBX_SERVER_NAME = '';

\$IMAGE_FORMAT_DEFAULT = IMAGE_FORMAT_PNG;
EOF
sed -i.bak '/post_max_size = 8M/c post_max_size = 32M' /etc/opt/remi/php73/php.ini 
sed -i.bak '/max_execution_time = 30/c max_execution_time = 300' /etc/opt/remi/php73/php.ini 
sed -i.bak '/max_input_time = 60/c max_input_time = 300' /etc/opt/remi/php73/php.ini 
sed -i.bak '/;date.timezone =/cdate.timezone = Asia/Shanghai' /etc/opt/remi/php73/php.ini 
systemctl restart php73-php-fpm
touch /usr/lib/systemd/system/zabbix_server.service
cat > /usr/lib/systemd/system/zabbix_server.service<<EOF
[Unit]
Description=Zabbix Server
After=syslog.target
After=network.target

[Service]
Environment="CONFFILE=/apps/zabbix/etc/zabbix_server.conf"
EnvironmentFile="-/root/zabbix-5.0.10/misc/init.d/gentoo/zabbix-server"
TYPE=forking
Restart=on-failure
PIDFile=/tmp/zabbix_server.pid
KillMode=control-group
ExecStart=/apps/zabbix/sbin/zabbix_server -c \$CONFFILE
ExecStop=/bin/kill -SIGTERM \$MAINPID
RestartSec=10s
TimeoutSec=infinity
[Install]
wantedBy=multi-user.target
EOF
touch /usr/lib/systemd/system/zabbix_agentd.service
cat > /usr/lib/systemd/system/zabbix_agentd.service<<EOF
[Unit]
Description=Zabbix agent 
After=syslog.target
After=network.target

[Service]
Environment="CONFFILE=/apps/zabbix/etc/zabbix_agentd.conf"
EnvironmentFile="-/root/zabbix-5.0.10/misc/init.d/debian/zabbix-agent"
TYPE=forking
Restart=on-failure
PIDFile=/tmp/zabbix_agentd.pid
KillMode=control-group
ExecStart=/apps/zabbix/sbin/zabbix_agentd -c \$CONFFILE
ExecStop=/bin/kill -SIGTERM \$MAINPID
RestartSec=10s
User=zabbix
Group=zabbix
[Install]
wantedBy=multi-user.target
EOF
systemctl daemon-reload
systemctl restart zabbix_server && systemctl enable --now zabbix_server
systemctl restart zabbix_agentd && systemctl enable --now zabbix_agentd
   exit


ss -ntlp|grep -wq 10051
if [ $? -eq 0 ];then
   $COLOR"$USER 服务启动成功"$END
    exit
else
   $COLOR"$USER 服务启动失败"$END
    exit      
fi





else
    $COLOR"未检测到mysql！请先安装mysql！"$END
    exit
fi


else
   $COLOR "源码包不存在！退出！"$END
    exit

fi
}


set_haporxy(){

yum -y install socat &> /dev/null
up_rs() {
SOCK=/var/lib/haproxy/haproxy.sock
read -p "$(echo -e '\033[1;32mWhich server group?:\033[0m')" SERVER
read -p "$(echo -e '\033[1;32mWhich server needs to be turned on?:\033[0m')" RS

echo "set weight $SERVER/$RS 1" | socat stdio $SOCK > haproxy.log
LINE=`egrep '[[:alnum:]]+' haproxy.log`
if [[ $LINE =~ [[:alnum:]]+  ]];then
   echo -e "\033[31mFail!check your profile！！\033[0m"
else
   echo -e "\033[35mOK!!!\033[0m"
fi
}

shutdown_rs(){
SOCK=/var/lib/haproxy/haproxy.sock
read -p "$(echo -e '\033[1;32mWhich server group?:\033[0m')" SERVER

read -p "$(echo -e '\033[1;32mWhich server needs to be shutdown?:\033[0m')" RS
echo "set weight $SERVER/$RS 0" | socat stdio $SOCK > haproxy.log
LINE=`egrep '[[:alnum:]]+' haproxy.log`
if [[ $LINE =~ [[:alnum:]]+  ]];then
   echo -e "\033[31mFail!check your profile！！\033[0m"
else
   echo -e "\033[35mOK!!!\033[0m"
fi
}

set_rs(){
SOCK=/var/lib/haproxy/haproxy.sock
read -p "$(echo -e '\033[1;32mWhich server group?:\033[0m')" SERVER
read -p "$(echo -e '\033[1;32mWhich server needs to be set up?:\033[0m')" RS
read -p "$(echo -e '\033[1;32mPlease enter weight:\033[0m')" WG

echo "set weight $SERVER/$RS  $WG" | socat stdio $SOCK > haproxy.log
LINE=`egrep '[[:alnum:]]+' haproxy.log`
if [[ $LINE =~ [[:alnum:]]+  ]];then
   echo -e "\033[31mFail!check your profile！！\033[0m"
else
   echo -e "\033[35mOK!!!\033[0m"
fi
}


while :;do
echo -e "\033[1;36m  1.turned on realserver      \033[0m"
echo -e "\033[1;36m  2.shutdown realserver      \033[0m"
echo -e "\033[1;36m  3.set weight        \033[0m"
echo -e "\033[1;36m  4.restart haproxy        \033[0m"
echo -e "\033[1;36m  5.exit        \033[0m"
read -p "$(echo -e '\033[1;32mInput options:\033[0m')" options
case $options in

1)
   up_rs
   ;;
2)
   
   shutdown_rs
   ;;
3)
   set_rs
   ;;
4)
   systemctl restart haproxy
   echo -e "\033[35mOK!!!\033[0m"
   ;;
5)
   break
   ;;
*)
   echo -e "\033[31mInput error！！！\033[0m"
   ;;
esac
done

}






















set_lvs_rs(){
#vip=10.0.0.100
mask='255.255.255.255'
dev=lo:1
rpm -q httpd &> /dev/null || yum -y install httpd &>/dev/null
#service httpd start &> /dev/null && echo "The httpd Server is Ready!"

#echo "`hostname -I`" > /var/www/html/index.html

read -p "$(echo -e '\033[1;32mstart还是stop rs？:\033[0m')" option

read -p "$(echo -e '\033[1;32m输入需要指定的vip:\033[0m')" vip



case $option in
start)
    
    echo 1 > /proc/sys/net/ipv4/conf/all/arp_ignore
    echo 1 > /proc/sys/net/ipv4/conf/lo/arp_ignore
    echo 2 > /proc/sys/net/ipv4/conf/all/arp_announce
    echo 2 > /proc/sys/net/ipv4/conf/lo/arp_announce
    ifconfig $dev $vip netmask $mask #broadcast $vip up
    #route add -host $vip dev $dev
    echo "The RS Server is Ready!"
    ;;
stop)
    ifconfig $dev down
    echo 0 > /proc/sys/net/ipv4/conf/all/arp_ignore
    echo 0 > /proc/sys/net/ipv4/conf/lo/arp_ignore
    echo 0 > /proc/sys/net/ipv4/conf/all/arp_announce
    echo 0 > /proc/sys/net/ipv4/conf/lo/arp_announce
    echo "The RS Server is Canceled!"
    ;;
*) 
    echo "Usage: $(basename $0) start|stop"
    exit 1
    ;;
esac


}


set_lvs_vs(){
#vip='10.0.0.100'
iface='lo:1'
mask='255.255.255.255'
port='80'
#rs1='192.168.8.101'
#rs2='192.168.8.102'
scheduler='wrr'
type='-g'
rpm -q ipvsadm &> /dev/null || yum -y install ipvsadm &> /dev/null

read -p "$(echo -e '\033[1;32mstart还是stop lvs？:\033[0m')" option

case $option in
start)
    read -p "$(echo -e '\033[1;32m输入需要指定的vip:\033[0m')" vip
    read -p "$(echo -e '\033[1;32m请输入后端rs:\033[0m')" rs1
    read -p "$(echo -e '\033[1;32m请输入后端rs:\033[0m')" rs2

    ifconfig $iface $vip netmask $mask #broadcast $vip up
    iptables -F
     
    ipvsadm -A -t ${vip}:${port} -s $scheduler
    ipvsadm -a -t ${vip}:${port} -r ${rs1} $type -w 1
    ipvsadm -a -t ${vip}:${port} -r ${rs2} $type -w 1
    echo "The VS Server is Ready!"
    ;;
stop)
    read -p "$(echo -e '\033[1;32m输入需要指定的vip:\033[0m')" vip
    ipvsadm -C
    ifconfig $iface down
    echo "The VS Server is Canceled!"
    ;;
*)
 i   echo "Usage: $(basename $0) start|stop"
    exit 1
    ;;
esac

}

set_sys(){
while :;do
echo -e "\033[1;36m  1.设置haporxy    \033[0m"
echo -e "\033[1;36m  2.设置lvs      \033[0m"
echo -e "\033[1;36m  3.设置rs服务器      \033[0m"
echo -e "\033[1;36m  4.退出      \033[0m"
read -p "$(echo -e '\033[1;32m请输入你的选项:\033[0m')" option

case $option in

1)
  set_haporxy
  ;;
2)
  set_lvs_vs
  ;;
3)
  set_lvs_rs
  ;;
4)
  break
  ;;
*)
  echo -e "\033[1;36m输入错误！ \033[0m"
esac
done
}



install_all(){
COLOR='echo -e \E[01;31m'
End='\033[0m'
while :;do
echo -e "\033[1;36m  1.安装httpd      \033[0m"
echo -e "\033[1;36m  2.安装mysql      \033[0m"
echo -e "\033[1;36m  3.安装php        \033[0m"
echo -e "\033[1;36m  4.安装nginx      \033[0m"
echo -e "\033[1;36m  5.安装jdk        \033[0m"
echo -e "\033[1;36m  6.安装memcached  \033[0m"
echo -e "\033[1;36m  7.安装docker     \033[0m"
echo -e "\033[1;36m  8.安装tengine    \033[0m"
echo -e "\033[1;36m  9.安装openresty  \033[0m"
echo -e "\033[1;36m  10.安装keepalived\033[0m"
echo -e "\033[1;36m  11.安装lua       \033[0m"
echo -e "\033[1;36m  12.安装HAProxy   \033[0m"
echo -e "\033[1;36m  13.安装wordpress \033[0m"
echo -e "\033[1;36m  14.安装tomcat    \033[0m"
echo -e "\033[1;36m  15.安装halo      \033[0m"
echo -e "\033[1;36m  16.安装redis     \033[0m"
echo -e "\033[1;36m  17.安装zabbix    \033[0m"
echo -e "\033[1;36m  18.退出          \033[0m"

read -p "$(echo -e '\033[1;32m请输入你的选项:\033[0m')" option
case $option in



1)
  install_httpd

   ;;
2)
  install_mysql
   ;;
3)
  install_php
   ;;
4)
  install_nginx
  ;;
5)
  install_jdk
  ;;
6)
  install_memcached
  ;;
7)
  yum_install_docker
  ;;
8)
  install_tengine
  ;;
9)
  install_openresty
  ;;
10)
  install_keepalived
  ;;
11)
  install_lua
  ;;
12)
  install_HAProxy
  ;;
13)
  install_wordpress
  ;;
14)  
  install_tomcat
  ;;
15)  
  install_halo
  ;;
16)
  install_redis
  ;;
17)
  install_zabbix
  ;;
18)
  break
  ;;
*)
  $COLOR"输入错误!!!"$END
   ;;
esac
done
}




while :;do
echo -e "\033[1;36m  1.安装服务          \033[0m"
echo -e "\033[1;36m  2.系统设置          \033[0m"
echo -e "\033[1;36m  3.一键服务          \033[0m"
echo -e "\033[1;36m  4.退出          \033[0m"
read -p "$(echo -e '\033[1;32m请输入你的选项:\033[0m')" option
case $option in 
1)
  install_all
  ;;
2)
  reboot_all
  ;;
3)
  set_sys
  ;;
4)
  break
  ;;
*)
  echo -e "\033[1;36m输入错误！\033[0m"
esac
done
