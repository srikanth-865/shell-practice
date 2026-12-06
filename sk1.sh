#!/bin/bash
source_dir=$1  #/var/log/roboshop
dest_dir=$2 #/var/log/archieve
mkdir -p "$source_dir"
mkdir -p "$dest_dir"
days=30

if [ -z "$source_dir" ] || [ -z "$dest_dir" ]; then
echo "provide a directory names "
exit 1
fi

if [ ! -d "$source_dir" ];then
echo "source Directory is not exist please check it"
exit 1
fi

if [ ! -d "$dest_dir" ];then
echo "dest Directory is not exist please check it"
exit 1
fi

files=$(find "$source_dir" -type f -name "*.log" -mtime +"$days")

# Check whether log files exist
if [ -z "$files" ]; then
    echo "No old log files found"
    exit 0
fi

while IFS= read -r file
do
echo "$file"
done <<<"$files"

archieve="$dest_dir/logs-archieve.tar.gz"

tar -czvf $archieve $files

if [ $? -ne 0 ]; then
echo "archieving is not done"
exit 1
else
echo "archieving is done"
while IFS= read -r file
do
rm -f "$file"
echo "log files are deleting "$file"
done <<<"$files"
fi