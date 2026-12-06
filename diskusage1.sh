#!/bin/bash

threshold=10
disk=$(df -hT | grep -v Filesystem)

while IFS= read -r line
do

usage=$(echo $line | awk '{print $6+0}')
partiton=$(echo $line | awk '{print $7}')

  
  if [ "$usage" -ge "$threshold" ]; then
 echo "Disk usage: $usage% and Partition: $partiton"
fi
done <<< "$disk"