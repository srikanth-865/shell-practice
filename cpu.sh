#!/bin/bash

threshold=0.1

cpu=$(ps aux --sort=-%cpu | awk 'NR>1' ) #{print $3, $11}'

while IFS= read -r line
do
    usage=$(echo "$line" | awk '{print $3}')
    process=$(echo "$line" | awk '{print $11}')

       if awk -v usage="$usage" -v threshold="$threshold" 'BEGIN {exit !(usage >= threshold)}'
    then
        echo "CPU usage: $usage% and Process: $process"
    fi

done <<< "$cpu"