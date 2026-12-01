#!/bin/bash
directory=$1 #"/var/log/roboshop"
days=14
if [ -z $directory ];then 
echo "please run with proper parameters [ERROR]"
exit 1
fi

if [ -d $directory ]
echo ""ERROR:: Directory: $SOURCE_DIR does not exist"
    exit 1
fi




