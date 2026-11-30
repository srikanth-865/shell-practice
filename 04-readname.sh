 #!/bin/bash

echo "Please enter your username::"
read USER_NAME # here USER_NAME is variable, whatever you enter in terminal stores in USER_NAME by read inbuilt keyword

echo "Username is $USER_NAME"

echo "Please enter your password::"
read -s PASSWORD

echo "Password is: $PASSWORD"