#!/bin/bash

# TIMESTAMP=$(date)
# echo "Time is: $TIMESTAMP"

START_TIME=$(date +%s) #by dynamically we are giving date values to a START_TIME variable by dynamically giving  by$

sleep 10  #it sleep in background 10 sec

END_TIME=$(date +%s)

TOTAL_TIME=$(($END_TIME-$START_TIME))

echo "Script executed in $TOTAL_TIME seconds"