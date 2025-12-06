#!/bin/bash

status="/home/apps/tomcat-restart.status"

now=`date +%d%m%Y`
date >> $status

service apache2 stop;

sh /home/apps/cs-tomcat-4380/bin/shutdown.sh; ps ax | grep "cs-tomcat-4380/conf" | cut -b1-06 | xargs -t kill

ps ax | grep "cs-tomcat-4380/conf" >> $status

sleep 10;

sh /home/apps/cs-tomcat-5380/bin/shutdown.sh; ps ax | grep "cs-tomcat-5380/conf" | cut -b1-06 | xargs -t kill

ps ax | grep "cs-tomcat-5380/conf" >> $status


sleep 10; echo "===== Stopped 4380 and 5380 tomacts =========" >> $status

echo "Starting 4380 and 5380 tomcats" >> $status

sh /home/apps/cs-tomcat-4380/bin/startup.sh
sleep 10
sh /home/apps/cs-tomcat-5380/bin/startup.sh
sleep 10

ps ax | grep "cs-tomcat-4380/conf" >> $status
ps ax | grep "cs-tomcat-5380/conf" >> $status

echo "SUCCESS : Tomcats started successfully" >> $status
date >> $status

