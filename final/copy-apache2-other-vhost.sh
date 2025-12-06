#!/bin/bash
##Requirments : 
## LogFormat : LogFormat "%t %D %h %m %v %r %>s %{User-Agent}i" combined

#Linux Commands
HOSTNAME="$(hostname)"

rm -rf /home/apache2logs; mkdir -p /home/apache2logs; cp -rf /var/log/apache2/other_vhosts_access.log* /home/apache2logs/; cd /home/apache2logs/; gzip -d other_vhosts_access.log.*; cat other_vhosts_access.log* > apache2-logs.txt; rm -rf /home/apache2logs/other_vhosts_access.log*; rm -rf /opt/scripts/copy-apache2-other-vhost.sh
