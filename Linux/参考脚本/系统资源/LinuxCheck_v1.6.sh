#!/bin/bash
############################################################
############################################################
export LANG=en_US
export UNAME=`uname -a`
export BASEDIR=/tmp/hik
export HOSTNAME=`hostname`
export VERSION=`[[ -f /bin/version  ]] && version|grep -i hik `
export IP_ADDRESS=`/sbin/ip a|grep -v inet6|grep inet|grep -v "127.0.0.1"|awk '{print $2}'|awk -F / '{print $1}'|head -1`
export SerialNum=`/sbin/dmidecode -t 1|grep "Serial Number"|awk -F ":" '{print $2}'`
export DATETIME=`date +"%Y%m%d%H%M"`
export INDEXF=${IP_ADDRESS}_${HOSTNAME}_${DATETIME}.html
export INDEXO=${BASEDIR}/${INDEXF}

if [ -d $BASEDIR ] ;then
	echo 
  else
        mkdir $BASEDIR
fi

touch ${INDEXO}
#Add new html output files to the list here:
echo "<html><head><title>Linux Script</title></head><body><h1>HikvisionOS Linux System Check Script</h1><pre>" > ${INDEXO}
echo '<a name=TopOfIndex>' >> ${INDEXO}
# End of new html output files

echo "${UNAME}<br>" >> ${INDEXO}
echo "<b>OS Version:</b> ${VERSION}<br>">> ${INDEXO}
echo "<b>Server Information / Note To Auditor:</b> ${INDEXF}<br><br><ul>">> ${INDEXO}
echo '<li><a href="#System">系统信息</a>' >> ${INDEXO}
echo '<li><a href="#Device">设备信息</a>' >> ${INDEXO}
echo '<li><a href="#Uptime">启动时间</a>' >> ${INDEXO}
echo '<li><a href="#Group">用户组信息</a>' >> ${INDEXO} 
echo '<li><a href="#DisplayPasswdFile">用户信息</a>' >> ${INDEXO}
echo '<li><a href="#DisplayHostFile">静态解析文件</a>' >> ${INDEXO}  
echo '<li><a href="#DNS">DNS客户端信息</a>' >> ${INDEXO}
echo '<li><a href="#Profile">全局环境变量</a>' >> ${INDEXO} 
echo '<li><a href="#Time">时间和时区</a>' >> ${INDEXO} 
echo '<li><a href="#Kernel">内核参数</a>' >> ${INDEXO} 
echo '<li><a href="#Cron">定时任务</a>' >> ${INDEXO}
echo '<li><a href="#PAM">PAM认证</a>' >> ${INDEXO}  
echo '<li><a href="#LVM">卷组/逻辑卷/物理卷</a>' >> ${INDEXO}
echo '<li><a href="#MountStatus">挂载状态</a>' >> ${INDEXO} 
echo '<li><a href="#fstab">自动挂载配置信息</a>' >> ${INDEXO} 
echo '<li><a href="#Network">网络信息</a>' >> ${INDEXO} 
echo '<li><a href="#Route">路由信息</a>' >> ${INDEXO} 
echo '<li><a href="#Disk">磁盘信息</a>' >> ${INDEXO} 
echo '<li><a href="#Firewall">防火墙信息</a>' >> ${INDEXO} 
echo '<li><a href="#LAST">用户登录信息</a>' >> ${INDEXO}
echo '<li><a href="#NTP">时钟同步信息</a>' >> ${INDEXO} 
echo '<li><a href="#PS">进程信息</a>' >> ${INDEXO}
echo '<li><a href="#COMPUTING">系统资源使用信息</a>' >> ${INDEXO} 
echo '<li><a href="#PORT">激活端口信息</a>' >> ${INDEXO}
echo '<li><a href="#LOG">错误日志信息</a>' >> ${INDEXO}

echo '<a name=System>' >> ${INDEXO}
echo "系统信息" >> ${INDEXO} 
echo '***********************' >> ${INDEXO} 
[[ -f /etc/os-release  ]] && cat /etc/os-release >> ${INDEXO}
[[ -f /bin/version ]] && /bin/version >> ${INDEXO}
[[ -f /bin/nkvers ]] && /bin/nkvers >> ${INDEXO}
echo "CPU信息" >> ${INDEXO}
lscpu >> ${INDEXO}
echo "内存详情" >> ${INDEXO}
cat /proc/meminfo  >> ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}



echo '<a name=Device>' >> ${INDEXO}

echo "设备信息" >> ${INDEXO}

echo '***********************' >> ${INDEXO}

/sbin/dmidecode -t 1  >> ${INDEXO}


echo '***********************' >> ${INDEXO}

echo '' >> ${INDEXO}

echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}

echo '' >> ${INDEXO}



# Script displays uptime

#

echo '<a name=Uptime>' >> ${INDEXO}
echo "启动时间" >> ${INDEXO}
echo '*********************' >> ${INDEXO}
uptime  >> ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO} 

# Script displays /etc/group file
# 
echo '<a name=Group>' >> ${INDEXO}
echo "用户组信息(关注有没有不常见组名称)" >> ${INDEXO}
echo '*********************' >> ${INDEXO}
 [[ -f /etc/group ]] && cat /etc/group >> ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO} 

#script displays /etc/passwd file
#
echo '<a name=DisplayPasswdFile>' >> ${INDEXO}
echo "用户信息(关注有没有异常用户名称)" >> ${INDEXO}
echo '*********************' >> ${INDEXO}
if [ -f /etc/passwd ];then
                cat /etc/passwd >> ${INDEXO}
else
                echo "No /etc/passwd file found" >> ${INDEXO}
fi
echo '***********************' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script displays /etc/hosts file
#
echo '<a name=DisplayHostFile>' >> ${INDEXO}
echo "静态解析文件" >> ${INDEXO}
echo '*********************' >> ${INDEXO}
if [ -f /etc/hosts ];then
	echo "/etc/hosts" >> ${INDEXO} && cat /etc/hosts >> ${INDEXO}
else
        echo "No /etc/passwd file found" >> ${INDEXO}
fi


echo '***********************' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script displays DNS

echo '<a name=DNS>' >> ${INDEXO}

echo "DNS客户端信息" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
echo "/etc/resolv.conf" >> ${INDEXO} && cat /etc/resolv.conf >> ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}


#script displays /etc/profile file
#
echo '<a name=Profile>' >> ${INDEXO}
echo "全局环境变量" >> ${INDEXO}
echo '*********************' >> ${INDEXO}
[[ -f /etc/profile ]] && cat /etc/profile >> ${INDEXO} || echo "No /etc/profile file found" >> ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script displays Time and Time zone

#

echo '<a name=Time>' >> ${INDEXO}

echo "时间和时区(检查时间和时区的准确性)" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
echo "系统时间" >> ${INDEXO}
[[ -f /bin/date ]]  && /bin/date >>${INDEXO} || echo "date命令不存在" >> ${INDEXO}   
[[ -f /bin/timedatectl ]]  && /bin/timedatectl  >> ${INDEXO} || echo "timedatectl命令不存在" >> ${INDEXO}
echo "硬件时间" >> ${INDEXO}
[[ -f /sbin/hwclock ]]  && /sbin/hwclock -r   >> ${INDEXO} || echo "hwclock命令不存在" >> ${INDEXO}
echo '***********************' >> ${INDEXO}

echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}

echo '' >> ${INDEXO}


#script displays limits.conf file
#
echo '<a name=Kernel>' >> ${INDEXO}
echo "ulimits参数" >> ${INDEXO}
echo '*********************' >> ${INDEXO}
if [ -f /etc/security/limits.conf ];then
		echo "/etc/security/limits.conf" >> ${INDEXO}
                cat /etc/security/limits.conf|grep -v ^#|grep -v ^$ >> ${INDEXO}
else
                echo "No /etc/security/limits.conf  file found" >> ${INDEXO}
fi
echo '' >> ${INDEXO}
if [ -f /etc/security/limits.d/20-nproc.conf  ];then

                echo "/etc/security/limits.d/20-nproc.conf " >> ${INDEXO}

                cat /etc/security/limits.d/20-nproc.conf |grep -v ^#|grep -v ^$ >> ${INDEXO}

else

                echo "No /etc/security/limits.d/20-nproc.conf   file found" >> ${INDEXO}

fi

echo "root用户ulimit -a" >> ${INDEXO}
ulimit  -a  >> ${INDEXO}

echo "/etc/sysctl.conf"  >> ${INDEXO}
cat /etc/sysctl.conf|grep -v ^#|grep -v ^$ >>${INDEXO}


echo '***********************' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script displays crontab info
#
echo '<a name=Cron>' >> ${INDEXO}
echo "定时任务" >> ${INDEXO}
echo '*********************' >> ${INDEXO}

for i in `ls /var/spool/cron`
do echo $i|awk '{print $1}'>> ${INDEXO};cat /var/spool/cron/$i >>${INDEXO}
done

echo '/etc/crontab' >> ${INDEXO}
cat /etc/crontab >> ${INDEXO}

echo '/etc/cron.*' >> ${INDEXO}
ls -l /etc/cron.*  >> ${INDEXO}


echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script Displaying user passwdpam

#

echo '<a name=PAM>' >> ${INDEXO}

echo "PAM认证" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
echo /etc/pam.d/system-auth >> ${INDEXO}
[[ -f /etc/pam.d/system-auth   ]] && cat /etc/pam.d/system-auth >> ${INDEXO} || echo "/etc/pam.d/system-auth文件不存在" >> ${INDEXO}
echo /etc/pam.d/sshd >> ${INDEXO}
[[ -f /etc/pam.d/sshd   ]] && cat /etc/pam.d/sshd >> ${INDEXO} || echo "/etc/pam.d/sshd文件不存在" >> ${INDEXO}
[[ -f /etc/pam.d/password-auth ]] && echo /etc/pam.d/password-auth >> ${INDEXO} || echo "/etc/pam.d/password-auth文件不存在" >> ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}


#script displays LVM

#

echo '<a name=LVM>' >> ${INDEXO}

echo "卷组/逻辑卷/物理卷" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
echo "Volume Group Info" >> ${INDEXO}
[[ -f /sbin/vgs  ]] &&  /sbin/vgs  >> ${INDEXO} || echo "vgs命令不存在，系统没有使用lvm管理磁盘"  >> ${INDEXO}
[[ -f /sbin/vgdisplay ]] &&  /sbin/vgdisplay  >> ${INDEXO} || echo "vgdisplay命令不存在，系统没有使用lvm管理磁盘"  >> ${INDEXO}
echo "Logical Volume Info" >> ${INDEXO}
[[ -f /sbin/lvs  ]] &&  /sbin/lvs  >> ${INDEXO} || echo "lvs命令不存在，系统没有使用lvm管理磁盘"  >> ${INDEXO}
[[ -f /sbin/lvdisplay ]] &&  /sbin/lvdisplay  >> ${INDEXO} || echo "lvdisplay命令不存在，系统没有使用lvm管理磁盘"  >> ${INDEXO}
echo "Physical Volume Info">> ${INDEXO}
[[ -f /sbin/pvs  ]] &&  /sbin/pvs  >> ${INDEXO} || echo "pvs命令不存在，系统没有使用lvm管理磁盘"  >> ${INDEXO}
[[ -f /sbin/pvdisplay ]] &&  /sbin/pvdisplay  >> ${INDEXO} || echo "pvdisplay命令不存在，系统没有使用lvm管理磁盘"  >> ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}


#script displays Filesystem MountStatus

#

echo '<a name=MountStatus>' >> ${INDEXO}

echo "挂载状态" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
echo "df -Th(重点关注/和/opt使用率有没有超过85%，文件系统大小分配是否合理)" >> ${INDEXO}
df -Th  >> ${INDEXO}
echo '' >> ${INDEXO}
echo "df -i" >> ${INDEXO}
df -i >> ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script displays Filesystem AutoMount file

#

echo '<a name=fstab>' >> ${INDEXO}

echo "自动挂载配置信息" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
cat /etc/fstab >> ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script displays  Network

#

echo '<a name=Network>' >> ${INDEXO}

echo "网络信息" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
echo "ip a命令展示"  >> ${INDEXO}
[[ -f /sbin/ip  ]] &&  /sbin/ip a >> ${INDEXO} ||  echo "ip命令不存在"  >> ${INDEXO}
echo '' >> ${INDEXO}
for i in `/sbin/ip a|grep UP|grep -v lo|awk -F : '{print $2}'`; do echo "/etc/sysconfig/network-scripts/ifcfg-$i" >>${INDEXO};cat /etc/sysconfig/network-scripts/ifcfg-$i>> ${INDEXO};echo '' >> ${INDEXO}; done

for i in `/sbin/ip a|grep UP|grep -v lo|awk -F : '{print $2}'`; do echo "ethtool $i">>${INDEXO};/sbin/ethtool $i>> ${INDEXO};/sbin/ethtool -g $i>> ${INDEXO};echo ''  >> ${INDEXO}; done

echo '' >> ${INDEXO}
echo "网卡速率"  >> ${INDEXO}
echo "IFACE   rxpck/s   txpck/s    rxkB/s    txkB/s   rxcmp/s   txcmp/s  rxmcst/s"  >> ${INDEXO}
sar -n DEV|grep Average|grep -v lo|awk '{$1="";print}' >>  ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}


#script displays route

echo '<a name=Route>' >> ${INDEXO}

echo "路由信息" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
if [ -f /sbin/route  ];then
	echo "route -n " >> ${INDEXO} && /sbin/route -n >> ${INDEXO}
elif [ -f /sbin/ip ];then
	echo "ip route" >> ${INDEXO}  && /sbin/ip route >> ${INDEXO}
else
	echo "route 和 ip 命令都不存在"  >> ${INDEXO}
fi

echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script displays Disk

echo '<a name=Disk>' >> ${INDEXO}

echo "磁盘信息" >> ${INDEXO}

echo '*********************' >> ${INDEXO}

echo "lsblk " >> ${INDEXO}
[[ -f /bin/lsblk ]]  && /bin/lsblk >> ${INDEXO} ||  echo "lsblk命令不存在"  >> ${INDEXO}

echo '' >> ${INDEXO}

echo "fdisk -l " >> ${INDEXO}
[[ -f /sbin/fdisk ]]  && /sbin/fdisk -l >> ${INDEXO} ||  echo "fdisk命令不存在"  >> ${INDEXO}

echo '' >> ${INDEXO}

echo "parted -l " >> ${INDEXO}
[[ -f /usr/sbin/parted ]]  && /usr/sbin/parted -l 2>/dev/null>> ${INDEXO} ||  echo "/usr/sbin/parted命令不存在"  >> ${INDEXO}

echo "lsscsi " >> ${INDEXO}
[[ -f /bin/lsscsi ]]  && /bin/lsscsi >> ${INDEXO} ||  echo "lsscsi命令不存在"  >> ${INDEXO}

echo "blkid " >> ${INDEXO}
[[ -f /sbin/blkid ]]  && /sbin/blkid  >> ${INDEXO} ||  echo "blkid命令不存在"  >> ${INDEXO}

echo "lspci" >> ${INDEXO}
[[ -f /sbin/lspci ]]  && /sbin/lspci  >> ${INDEXO} ||  echo "lspci命令不存在"  >> ${INDEXO}


echo '' >> ${INDEXO}
echo "块文件" >> ${INDEXO}
find /dev -type b |xargs ls -la >>  ${INDEXO}
echo '' >> ${INDEXO}
echo "/dev/disk/by-id/" >> ${INDEXO}
ls -l /dev/disk/by-id/|awk '{print $9$10$11}'|grep -v sr  >>  ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}


#script displays Firewall

echo '<a name=Firewall>' >> ${INDEXO}

echo "防火墙信息" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
systemctl status firewalld|grep running >/dev/null 
if [ $? = 0 ];then
	echo "firewall-cmd --list-all"  >> ${INDEXO}
	firewall-cmd --list-all   >> ${INDEXO}
	for i in `ls  /etc/firewalld/services|grep -v old`; do echo /etc/firewalld/services/$i >> ${INDEXO} ; cat /etc/firewalld/services/$i >> ${INDEXO}; done 
	echo '' >> ${INDEXO}
	echo "firewall-cmd --get-active-zones"  >> ${INDEXO}
	firewall-cmd --get-active-zones >> ${INDEXO}
else
	echo "firewalld not running"   >> ${INDEXO}
fi
echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}


#script displays  LAST


echo '<a name=LAST>' >> ${INDEXO}

echo "用户登录信息" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
echo "lastlog" >> ${INDEXO}
lastlog >> ${INDEXO}
echo '' >> ${INDEXO}
echo "last" >> ${INDEXO}
last>> ${INDEXO}
echo '' >> ${INDEXO}
echo "who" >> ${INDEXO}
who>> ${INDEXO}
echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script displays NTP
echo '<a name=NTP>' >> ${INDEXO}

echo "时钟同步信息" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
systemctl status ntpd|grep running >/dev/null
if [ $? = 0 ];then
	echo "ntpd is running" >> ${INDEXO}
	echo "ntpq -p" >> ${INDEXO}
	ntpq -p >> ${INDEXO}
 	echo "cat /etc/ntp.conf" >> ${INDEXO}
else
	echo "ntpd not running" >> ${INDEXO}

echo '' >> ${INDEXO}
systemctl status chronyd|grep running >/dev/null
fi
if [ $? = 0 ];then

	echo "chronyd is running" >> ${INDEXO}
        echo "chronyc sources -v" >> ${INDEXO}

        chronyc sources -v >> ${INDEXO}
	echo '' >> ${INDEXO}
        echo "cat /etc/chrony.conf" >> ${INDEXO}
	cat /etc/chrony.conf >> ${INDEXO}

else

        echo "chronyd not running" >> ${INDEXO}
fi
echo "ntp 进程信息" >> ${INDEXO}
/bin/ps -ef|grep -v grep |grep ntp >> ${INDEXO}

echo '***********************' >> ${INDEXO}
echo '' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script displays PS
echo '<a name=PS>' >> ${INDEXO}

echo "进程信息占用资源情况(重点关注占用资源较大进程是否正常)" >> ${INDEXO}

echo '*********************' >> ${INDEXO}
echo "CPU占用前20进程" >>${INDEXO}
ps aux|head -1 >>${INDEXO} 
ps aux|grep -v PID|sort -rn -k +3|head -n 20  >> ${INDEXO}

echo '' >> ${INDEXO}
echo "物理内存占用前20进程" >> ${INDEXO}
ps aux|head -1 >> ${INDEXO};ps aux|grep -v PID|sort -rn -k +4 |head -n 20 >> ${INDEXO}

echo '' >> ${INDEXO}
echo "虚拟内存占用前20进程" >> ${INDEXO}
ps aux|head -1 >> ${INDEXO};ps aux|sort -rn -k5 |head  -n 20 >> ${INDEXO}

echo '' >> ${INDEXO}
echo "连接数最大的前10进程" >> ${INDEXO}
/sbin/ss -tnp|grep -v "State"|awk '{print $6}'|awk -F '"' '{print $2}'|awk '{++S[$1]} END {for (a in S) print a,S[a]}'|sort -nr -k2|head  >>${INDEXO} 

echo '' >> ${INDEXO}
echo "TCP连接状态统计" >> ${INDEXO}
[[ -f /bin/netstat  ]] && /bin/netstat -n|awk '/^tcp/ {++S[$NF]} END {for(a in S) print a, S[a]}' >> ${INDEXO} || echo "/bin/netstat命令不存在" >>${INDEXO}

echo '***********************' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script displays computing resource 
#
echo '<a name=COMPUTING>' >> ${INDEXO}
echo "系统资源使用情况" >> ${INDEXO}
echo '*********************' >> ${INDEXO}
echo "CPU usage" >> ${INDEXO}
[[ -f /bin/mpstat  ]] && mpstat -P ALL  >> ${INDEXO} || echo "/bin/mpstat命令不存在" >>${INDEXO}
sar 1 5 >> ${INDEXO}
echo '' >> ${INDEXO}
echo "MEM usage" >> ${INDEXO}
free -h >> ${INDEXO}
vmstat 1 5 >> ${INDEXO}
echo '' >> ${INDEXO}
echo "iostat" >> ${INDEXO}
[[ -f /bin/iostat  ]] && /bin/iostat >> ${INDEXO} || echo "/bin/iostat命令不存在" >>${INDEXO}

echo "进程占用IO情况" >> ${INDEXO}
[[ -f /bin/iotop  ]] && /bin/iotop -botq -n 5 -d 1  >> ${INDEXO} || echo "/bin/iotop命令不存在" >>${INDEXO}

echo "当天sar数据情况" >> ${INDEXO}
sar -A >> ${INDEXO}

echo "进程当前占用资源情况" >> ${INDEXO}
[[ -f /bin/pidstat  ]] && /bin/pidstat -r -u -d -l >> ${INDEXO}  || echo "/bin/pidstat命令不存在" >>${INDEXO}
echo "进程占用IO情况" >> ${INDEXO}

echo '***********************' >> ${INDEXO}
echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}

#script displays open port info
#
echo '<a name=PORT>' >> ${INDEXO}
echo "已激活端口" >> ${INDEXO}
echo '*********************' >> ${INDEXO}
[[ -f /bin/netstat  ]] && /bin/netstat -anpo|grep -v -i unix|grep -v -E "tcp6|udp6"|grep -v Proto|grep -v raw6   >> ${INDEXO} || echo "/bin/netstat命令不存在" >>${INDEXO}
echo '***********************' >> ${INDEXO}

echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}

echo '' >> ${INDEXO}




#系统错误日志信息

#

echo '<a name=LOG>' >> ${INDEXO}
echo '*********************' >> ${INDEXO}
#echo "/var/log/messages" >> ${INDEXO}

#echo '*********************' >> ${INDEXO}
#echo "/var/log/messages" >> ${INDEXO}
#cat /var/log/messages|grep -i error >> ${INDEXO}

echo " " >> ${INDEXO}
echo "dmesg" >> ${INDEXO}
dmesg |egrep -i "error|failed" >> ${INDEXO}

echo " " >> ${INDEXO}

echo "/var/log/secure" >> ${INDEXO}
cat /var/log/secure|egrep -i "error|failed" >> ${INDEXO}



echo " " >> ${INDEXO}

echo "/var/log/boot.log" >> ${INDEXO}
cat /var/log/boot.log |egrep -i "error|failed" >> ${INDEXO}

echo '***********************' >> ${INDEXO}

echo '<a href=#TopOfIndex>Return to Top</a>' >> ${INDEXO}
echo '' >> ${INDEXO}


echo "报告已经生成在 <${INDEXO}> 点击下载脚本结果可以传回本地"