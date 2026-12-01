#!/bin/bash
directory="/var/log/roboshop"
days=14
if [ -z "$directory" ];then 
echo "please run with proper parameters [ERROR]"
exit 1
fi

if [ ! -d "$directory" ];then
echo "ERROR:: Directory: $SOURCE_DIR does not exist"
    exit 1
fi

echo "directory is there running"
files=$(find $directory -name "*.log" -type f -mtime +$days)

if [ -z "$files"  ]; then   #we are giving condition is the files are there or not
echo " No files are there in directory"
exit 0
fi

echo " files are there retieving"

while IFS= read -r file
do

  echo "files are $file"
done <<< "$files"
