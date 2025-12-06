#!/bin/bash
##Requirments : 
## LogFormat : LogFormat "%t %D %h %m %v %r %>s %{User-Agent}i" combined

#Linux Commands
HOSTNAME="$(hostname)"

rm -rf /home/apache2logsnew; mkdir -p /home/apache2logsnew; cp -rf /var/log/apache2/other_vhosts_access.log* /home/apache2logsnew/; cd /home/apache2logsnew/; gzip -d other_vhosts_access.log.*; cat other_vhosts_access.log* > apache2-logs.txt; rm -rf /home/apache2logsnew/other_vhosts_access.log*

filename='apache2-logs.txt'
while read line; do
    # reading each line
    str="";    
    b="klevu-";
    str=`echo $line | grep -o "$b.*"`;    
    IFS='&%';
    array="";
    read -ra array <<< "$str";
    if [ -n "$array" ]; then
        `echo "${array[0]}" >> 1.txt`;
    fi
    IFS='';
done < $filename

awk '{print $1}' 1.txt |sort|uniq > $HOSTNAME.txt
