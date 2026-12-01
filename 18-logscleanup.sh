#!/bin/bash

SOURCE_DIR=$1
DAYS=${2:-14} # default it will set to 2 days, if not then it will set to 14 days

if [ -z "$SOURCE_DIR" ]; then   #-z parameters is present or not means we have to pass in cli /var/log/roboshop
    echo "ERROR:: Missing parameters"
    echo "USAGE:: $0 <source-dir> [days(optional default to 14)]"
    exit 1 # 1 means error passing
fi

if [ ! -d "$SOURCE_DIR" ]; then #directory is present or not /var/log/roboshop/
    echo "ERROR:: Directory: $SOURCE_DIR does not exist"
    exit 1
fi

echo "Scanning $SOURCE_DIR for log files older than 14 days"

FILES=$(find $SOURCE_DIR -name "*.log" -type f -mtime +$DAYS) #main use this for finding logs on which directtory or folder 

if [ -z "$FILES" ]; then   #here -z is used for file check  avaiable or not here
    echo "No log files older than 14 days found"
    exit 0
fi

while IFS= read -r FILE
do
    echo "File to be deleted: $FILE"
    rm -f $FILE
    echo "File $FILE deleted"
done <<< "$FILES"

# < -> for file
# <<< -> variable in the file