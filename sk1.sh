#!/bin/bash

threshold=20
disk=$(df -hT)

usage=$($disk | awk '{print $6+0}')
echo : "$usage" 

