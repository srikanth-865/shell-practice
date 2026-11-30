#!/bin/bash
user_id=$(id -u)
if [ $user_id -ne 0 ];then
echo "please run with root user"
exit 1
fi

dnf list installed $1 

validate()
{
    if [ $2 - ne 0 ];then
    echo "$1 is not installed"
    exit 1
    else
    echo "$1 is installed successfully"
    fi
}

if [ $? -eq 0 ];then
echo "$1 is already installed...........skipping"
validate $1 $?
else 
echo "-----installing $1 ---------"
dnf install $1 -y
validate $1 $?
fi