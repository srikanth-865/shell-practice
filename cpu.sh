#!/bin/bash

threshold=0.1

cpu=$(ps aux --sort=-%cpu | awk 'NR>1 {print $3, $11}')

while IFS= read -r line
do
    usage=$(echo "$line" | awk '{print $3}')
    process=$(echo "$line" | awk '{print $1 $11}')

    if [ "$usage" -ge "$threshold" ]; then
        echo "Memory usage: $usage% and Process: $process"
    fi

done <<< "$cpu"