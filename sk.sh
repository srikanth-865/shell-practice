#!/bin/bash
start_time=$(date +%S)
sleep 5

stop_time=$(date +%S)
total_time= $($(stop_time)-$(start_time))
echo "total time is $total_time"
