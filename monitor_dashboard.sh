#!/bin/bash

LOGFILE="monitor.log"

while true
do
clear

echo "DEVOPS SERVICE MONITOR"
echo "Updated: $(date)"
echo "----------------------------------------------"
printf "%-30s %-10s %-10s\n" "SERVICE" "STATUS" "RESPONSE"
echo "----------------------------------------------"

while read service
do

status=$(curl -L -o /dev/null -s -w "%{http_code}" $service)
time=$(curl -L -o /dev/null -s -w "%{time_total}" $service)

if [ "$status" = "200" ]
then
printf "%-30s %-10s %-10s\n" "$service" "OK" "${time}s"
echo "$(date) $service OK ${time}s" >> $LOGFILE
else
printf "%-30s %-10s %-10s\n" "$service" "DOWN" "$status"
echo "$(date) $service ERROR $status" >> $LOGFILE
fi

done < services.txt

echo ""
echo "Refreshing in 5 seconds..."

sleep 5

done
