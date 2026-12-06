#!/bin/bash

threshold=20
disk=$(df -hT | grep -v Filesystem)

while IFS= read -r line
do

usage=$(echo $line | awk '{print $6+0}')
partiton=$(echo $line | awk '{print $7}')

  echo "Disk usage: $usage and Partition: $partition"

done <<< "$disk"