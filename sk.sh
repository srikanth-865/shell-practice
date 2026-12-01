#!/bin/bash
directory="/var/log/roboshop"
days=14
if [ -z "$directory" ];then   #	checking Is the directory variable empty?
echo "please run with proper parameters [ERROR]"
exit 1
fi

if [ ! -d "$directory" ];then #checking	Does the directory NOT exist?
echo "ERROR:: Directory: $SOURCE_DIR does not exist"
    exit 1
fi

echo "directory is there running"
files=$(find $directory -name "*.log" -type f -mtime +$days)

if [ -z "$files"  ]; then  #we are checking whether the find command returned any filenames
echo " No files are there in directory"
exit 0
fi

echo " files are there retieving"

while IFS= read -r file
do

  echo "files are $file"
  rm -f $file
  echo  "deleting the file $file"
done <<< "$files"
