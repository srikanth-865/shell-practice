#!/bin/bash

threshold=20
diskusage=$(df -hT | grep -v Filesystem)

while IFS= read -r file
do

usage=$( echo  $file | awk '{print $6}')
partition=$( echo $file | awk '{print $7}')

done <<< "$diskusage"
