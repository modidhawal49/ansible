#!/bin/bash
export JAVA_HOME=/root/work/jdk1.7.0_25
export PATH=$JAVA_HOME/bin:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:/usr/games
export CLASSPATH=.:$JAVA_HOME/lib
HOSTNAME=$(hostname)
status="/root/swap.status"
date >> $status

trigger=1

sswap=$(free | awk '/Swap/{printf("%.2f%"), $3/$2*100}')
echo $sswap >> $status

#We set a response variable to the word "greater" if the current
#load is greater than our trigger that we set.
response=`echo | awk -v T=$trigger -v L=$sswap 'BEGIN{if ( L > T){ print "greater"}}'`

#If the response is set to "greater" we run the sar -q command
#and pipe | that data to the mail command for recipient@example.com
#this sends an e-mail with the server's recent load averages there.
if [[ $response = "greater" ]]
then
java -cp `echo ls /root/work/ns-mail/lib/*.jar | tr ' ' ':'` ns.email.Email dhawal.modi@klevu.com  [URGENT]-[$HOSTNAME]-swap-memory-utilization-started Take-Actions-ASAP
java -cp `echo ls /root/work/ns-mail/lib/*.jar | tr ' ' ':'` ns.email.Email girish.patel@klevu.com  [URGENT]-[$HOSTNAME]-swap-memory-utilization-started Take-Actions-ASAP
java -cp `echo ls /root/work/ns-mail/lib/*.jar | tr ' ' ':'` ns.email.Email niraj.aswani@klevu.com  [URGENT]-[$HOSTNAME]-swap-memory-utilization-started Take-Actions-ASAP
fi

echo "check done" >> $status
