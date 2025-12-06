#!/bin/bash
# pull-datasync.sh : Pull ovh klevu updates down from master to backup server via rsync

status="/root/datasync.status"
date >> $status
if [ -d /tmp/.rsync.pulldata.lock ]; then
echo "FAILURE : rsync lock exists : Perhaps there is a lot of new data to pull from the master server. Will retry shortly" > $status
exit 1
fi

/bin/mkdir /tmp/.rsync.pulldata.lock

if [ $? = "1" ]; then
echo "FAILURE : can not create lock" >> $status
exit 1
else
echo "SUCCESS : created lock" >> $status
fi

echo "===== Beginning rsync ====="

nice -n 20 /usr/bin/rsync -axvz --delete-after --modify-window=5 -e 'ssh -p13752' root@51.210.99.99:/root/apps/solr-home /home/apps --exclude "core*/conf" --exclude "klevu-*" --exclude "core*/data" --exclude "*.tgz" --exclude "solr.xml" --exclude "core-backups" --exclude "core*/auto-suggestion.txt" --exclude "stats-cache-folder" --exclude "core-max-prices" --exclude "manual-syns" --exclude "core-klevu-product-presence"  --exclude "store-features-to-update"  --exclude "phrases-storage" > temp.txt
echo temp.txt >> $status
mkdir -p /home/apps/solr-home/store-features-to-update
for i in `cat temp.txt | grep "features/list" | cut -f2 -d'/'`;do touch /home/apps/solr-home/store-features-to-update/$i;done
mkdir -p /home/apps/queue-manager/klevu-rest-records-storage;
mkdir -p /root/apps/solr-home/manual-syns/csvs-storage
nice -n 20 /usr/bin/rsync -axvz --delete-after --modify-window=1 -e 'ssh -p13752' root@51.210.99.99:/root/apps/manual-syns/csvs-storage /root/apps/solr-home/manual-syns/ >> $status 
nice -n 20 /usr/bin/rsync -axvz --delete-after --modify-window=1 -e 'ssh -p13752' root@51.210.99.99:/root/apps/filters /root/apps/
nice -n 20 /usr/bin/rsync -axvz --delete-after --modify-window=5 -e 'ssh -p13752' root@51.210.99.99:/root/apps/solr-home/phrases-storage/src-storage /home/apps/solr-home/phrases-storage >> $status
#nice -n 20 /usr/bin/rsync -axvz --delete-after --modify-window=1 -e ssh root@149.202.68.48:/root/apps/filters /root/apps/

if [ $? = "1" ]; then
echo "FAILURE : rsync failed. Please refer to solution documentation" >> $status
exit 1
fi

echo "===== Completed rsync ====="

/bin/rm -rf /tmp/.rsync.pulldata.lock
echo "SUCCESS : rsync completed successfully" >> $status
