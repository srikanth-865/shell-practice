#!/bin/bash
user_id=$(id -u)
if [ $user_id -ne 0 ];then
echo "user run as normal not root"
exit 1
else
echo "i am continue"
fi