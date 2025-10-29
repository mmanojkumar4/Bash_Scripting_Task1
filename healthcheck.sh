
#!/bin/bash

LOGFILE="healthlog.txt"
DATE=$(date)
#DATE=$(date '+%Y-%m-%d %H:%M:%S')

>$LOGFILE    #Erase data every new update

echo " Date and Time:" >> $LOGFILE
date >> $LOGFILE
echo "" >> $LOGFILE

echo " Uptime:" >> $LOGFILE
uptime >> $LOGFILE
echo "" >> $LOGFILE

echo " CPU Load (from uptime):" >> $LOGFILE
uptime | awk -F'load average:' '{ print $2 }' >> $LOGFILE
echo "" >> $LOGFILE

echo " Memory Usage (in MB):" >> $LOGFILE
free -m >> $LOGFILE
echo "" >> $LOGFILE

echo " Disk Usage:" >> $LOGFILE
df -h >> $LOGFILE
echo "" >> $LOGFILE

echo " Top 5 Memory Consuming Processes:" >> $LOGFILE
ps aux --sort=-%mem | head -n 6 >> $LOGFILE
echo "" >> $LOGFILE

echo " Service Status:" >> $LOGFILE
for service in ssh nginx
do
    if systemctl is-active --quiet $service; then
        echo "$service: Running" >> $LOGFILE
    else
        echo "$service: Not Running" >> $LOGFILE
    fi
done
echo "" >> $LOGFILE

echo "" >> $LOGFILE
 

echo "Healthcheck Completed " >> $LOGFILE
echo "completed at time: $(date '+%Y-%m-%d %H:%M:%S') " >> $LOGFILE
