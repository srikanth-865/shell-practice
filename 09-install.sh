#!/bin/bash
# we are installing dynamicalyy by passing in terminal sh 09-install.sh redis mysql
user_id=$(id -u)
if [ $user_id -ne 0 ];then
echo "please run with root user"
exit 1
fi
 
validate()
{
    if [ $2 -eq 0 ];then
    echo "$i is installed"
    exit 1
    else
    echo "$i is not installed"
    fi
}

for i in $@ 
do
dnf list installed $i
if [ $? -eq 0 ];then
echo "$i :is already installed skipping ...."
else 
echo "-----installing $i ---------"
dnf install $i -y
validate $i $?
fi
done