#!/bin/bash
user_id=$(id -u)
if [ $user_id -ne 0 ];then
echo "please run with root user"
exit 1
else
dnf list installed $1
if [ $? -ne 0 ];then
echo "$1 is already installed"
else 
echo "-----installing $1 ---------"
dnf install $1 -y
if [ $? -eq 0 ];then
 echo "------$1 is installed successfully------"
else
echo "$1 is installed  fail"
fi
fi
fi