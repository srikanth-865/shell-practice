#!/bin/bash
# num=$1
# if [ $((num%2)) -eq 0 ];then  #[ 0 -eq 0 ]     first (4%2) ,then $(0) replace by 0 
# echo " $num is even"
# else
# echo "$num is odd"
# fi

#or

# num=4
# if (( num%2 == 0 ));then
# echo " $num is even"
# else
# echo "$num is odd"
# fi


num=4
div=$(($num%2))
if [ $div -eq 0 ]; then
echo "even number"
else
echo "odd number"
fi