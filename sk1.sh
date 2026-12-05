#!/bin/bash

filename=$1
if [ $# -ne 1 ];then
echo "provide path of file"
exit 1
fi

if [ -f $1 ];then
echo "file is exist"
else
echo "file is not exist"
fi