#!/bin/bash
#
#********************************************************************
#Author:            SongTaotao
#QQ:                1321135962
#Date:              2021-10-18
#FileName:          guess.sh
#URL:               http://www.owlet.cc
#Description:       The test script
#Copyright (C):     2021 All rights reserved
#********************************************************************
COLOR='echo -e \E[1;36m'
END='\E[0m'

read -p "请输入你想猜的数字大小区间(100或100的倍数)，此大小区间决定你能猜的次数(q退出游戏)：" INPUT_NUM

if [ $INPUT_NUM = q ] &> /dev/null;then
exit
elif [[ $INPUT_NUM =~ ^[1-9]+[0]+$ ]] &> /dev/null;then

NUM=$[RANDOM%$INPUT_NUM]
var=0
if [ $INPUT_NUM -lt 500 ];then
    var=6
elif [ $INPUT_NUM -lt 1000 ];then
    var=8
else
    var=10
fi
$COLOR "本轮你可以猜想$var次" $END
    while [ $var -ne 0 ] ;do
    echo 
            read -p "请输入你猜的数字：" TEST_NUM
            if [ $TEST_NUM -gt $INPUT_NUM ] &> /dev/null;then
                $COLOR "你输入了错误的数值，你浪费了一次机会！" $END
                let var-=1 

            elif [ $TEST_NUM -eq $NUM ] &> /dev/null;then
                echo -e "\E[1;33m 你猜对了！" $END
                break

            elif [ $TEST_NUM -lt $NUM ] &> /dev/null;then
                $COLOR "数字太小了！" $END
                let var-=1

            elif [ $TEST_NUM -gt $NUM ] &> /dev/null;then 
                $COLOR "数字太大了！" $END
                let var-=1

            elif [ $TEST_NUM = q ] &> /dev/null;then
                $COLOR "再见~" $END
                exit
            else
                $COLOR "请输入数字！" $END
            fi

              [ $var -gt 0 ] && echo -e "你还剩余次数:\E[1;31m$var\E[0m" || echo -e "\E[1;31m你已经失败了！\E[0m"
    done
else
    $COLOR "请输入正确的区间!" $END
    ./guess.sh
fi

