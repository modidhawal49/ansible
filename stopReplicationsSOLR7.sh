#!/bin/bash
date >> /home/apps/polling-log.txt;
echo "firing disable poll for SOLR 7" >> /home/apps/polling-log.txt;
cd /home/apps/solr-home;
for i in `less solr.xml | cut -f3 -d'=' | cut -f2 -d'"' | egrep "core[0-9]"`;do curl -L -s "http://localhost:8984/solr/$i/replication?command=disablepoll";done >> /home/apps/polling-log.txt
