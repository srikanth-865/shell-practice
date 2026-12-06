#!/bin/bash

threshold=20
disk=$(df -hT | grep -v Filesystem)

while IFS= read -r line
do

usage=$($line | awk '{print $6+0}')

echo : "$usage" 

done <<< "$disk"