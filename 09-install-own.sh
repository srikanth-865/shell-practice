#!/bin/bash
# we are installing dynamicalyy by passing in terminal sh 09-install.sh redis mysql

logs_folder="/var/log/shell"  #here shell is directory 
sudo mkdir -p $logs_folder
sudo chmod -R 755 $logs_folder
sudo chown -R ec2-user:ec2-user $logs_folder
logs_file="$logs_folder/$0.log" #inside shell file name as sk.sh.log

Timestamp=$(date "+%Y-%m-%d %H %M:%S")

user_id=$(id -u)
if [ $user_id -ne 0 ];then
echo "please run with root user" | tee -a $logs_file
exit 1
fi
 
validate()
{
    if [ $2 -eq 0 ];then
    echo "$Timestamp  $i is installed" | tee -a $logs_file
    exit 1
    else
    echo "$Timestamp $i is not installed" | tee -a $logs_file
    fi
}

for i in $@ 
do
dnf list installed $i
if [ $? -eq 0 ];then
echo "$Timestamp $i :is already installed skipping ...."  | tee -a $logs_file
else 
echo "-$Timestamp --installing $i package ---------"
dnf install $i -y  &>> $logs_file
validate $i $?
fi
done