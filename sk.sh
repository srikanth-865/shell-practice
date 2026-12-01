#!/bin/bash
user_id=$(id -u)
if [ $user_id -ne 0 ];then
echo "please run with root user"
exit 1
fi
 
validate()
{
    if [ $2 -eq 0 ];then
    echo "$1 is not installed"
    exit 1
    else
    echo "$1 is installed successfully"
    fi
}

for i in $@ 
do

dnf list installed $i
if [ $? -eq 0 ];then
echo "already installed skipping ...."
else 
echo "-----installing $1 ---------"
dnf install $i -y
validate $1 $?
fi
done