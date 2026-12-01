#!/bin/bash
# we are installing dynamicalyy by passing in terminal sh 09-install.sh redis mysql

logs_folder="/var/log/shell"
sudo mkdir -p $logs_folder
sudo chmod -R 755 $logs_folder
sudo chown -R ec2-user:ec2-user $logs_folder
logs_file="$logs_folder/$0.log"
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