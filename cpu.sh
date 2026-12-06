#!/bin/bash

threshold=0.1

memory=$(ps aux --sort=-%mem | awk 'NR>1 {print $4, $11}')

while IFS= read -r line
do
    usage=$(echo "$line" | awk '{print $3}')
    process=$(echo "$line" | awk '{print $1 $11}')

    if [ "$usage" -ge "$threshold" ]; then
        echo "Memory usage: $usage% and Process: $process"
    fi

done <<< "$memory"