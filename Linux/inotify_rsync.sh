#!/bin/bash

#注意最后的/
SRC='/data/www/'
DEST='rsyncuser@10.0.0.202::backup'

#Ubuntu20.04不支持 --password-file=/etc/rsync.pas，可以使用下面的变量实现
#export RSYNC_PASSWORD=123456

#rpm -q inotify-tools &> /dev/null  ||yum -y install  inotify-tools
#rpm -q rsync &> /dev/null  || yum -y install rsync

inotifywait  -mrq  --exclude=".*\.swp" --timefmt '%Y-%m-%d %H:%M:%S' --format "%T %w%f event: %e" -e create,delete,moved_from,moved_to,close_write,attrib ${SRC} | while read DATE TIME DIR FILE;do
        FILEPATH=${DIR}${FILE}
        rsync -az --delete  --password-file=/etc/rsync.pas $SRC $DEST && echo "At ${TIME} on ${DATE}, file $FILEPATH was backuped up via rsync" >> /var/log/changelist.log
       #rsync -az --delete  $SRC $DEST && echo "At ${TIME} on ${DATE}, file $FILEPATH was backuped up via rsync" >> /var/log/changelist.log
done
