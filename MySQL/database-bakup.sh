#!/bin/bash
userName=root
hostIP=localhost
userPwd=")&09@zzy.com"
port=3306
logFile=/tmp/log.log
databaseFile=/tmp/database
## 获取数据库名称到文件
function getDatabaseName(){
    mysql -u${userName} -h${hostIP} -p${userPwd} -P${port} -e "select now();" >>$logFile 2>&1
    if [ $? -ne 0 ];then
       echo -e "\033[31m 数据库密码或端口错误 \033[0m"
       exit 1
    fi
    mysql -u${userName} -h${hostIP} -p${userPwd} -P${port} -e "select concat('uusafe_paas_',company_code) as company_code from \`uusafe-core\`.saas_company where status = 0" -X |egrep '<field'|awk -F '>*<' '{print $2}'|cut -f2 -d'>' > ${databaseFile} 2>&1
    echo 'uusafe-core' >> ${databaseFile}
  echo mysql >> ${databaseFile}
}

## 备份数据库
function backupDB(){
    # dbs=$(awk '{for(i=1;i<=NR;i++) printf("%s ",$i);}' ${databaseFile})
  for dbname in $(cat ${databaseFile})
  do
    /opt/mysql/bin/mysqldump -u${userName} -h${hostIP} -p${userPwd} -P${port} --databases ${dbs} -R --default-character-set=utf8 -c --skip-add-locks --skip-lock-tables ${dbname} > /tmp/${dbname}  2>&1
    if [ $? -eq 0 ];then
      echo -e "\033[32m 数据库${dbname} 备份成功 \033[0m"
      echo -e "\033[32m 对应备份文件为/tmp/${dbname} \033[0m"
      sed -i '1d' /tmp/${dbname}
    else
       echo -e "\033[31m 数据库${dbs} 失败,请查看文件--$backupFile\033[0m"
       exit 1
    fi
  done
}
getDatabaseName
backupDB
