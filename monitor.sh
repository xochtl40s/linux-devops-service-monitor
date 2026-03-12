#!/bin/bash

LOGFILE="monitor.log"

echo "Monitoring started $(date)" >> $LOGFILE

while read service
do

status=$(curl -L -o /dev/null -s -w "%{http_code}" $service)
time=$(curl -L -o /dev/null -s -w "%{time_total}" $service)

if [ $status -eq 200 ]
then
   echo "$(date) $service OK ${time}s" | tee -a $LOGFILE
else
   echo "$(date) $service ERROR $status" | tee -a $LOGFILE
fi

done < services.txt
