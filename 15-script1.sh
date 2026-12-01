#!/bin/bash

COUNTRY=INDIA

echo "Country: $COUNTRY"
echo "PID of script-1: $$"  #checkcing the PID of this file

#sh 16-script-2.sh
source ./16-script2.sh


# When you use source:
# 1. Script 1 creates the variable COUNTRY=INDIA.
# 2. Script 1 executes script 2 in the same shell process.
# 3. Script 2 can access the COUNTRY variable.
# 4. Both scripts have the same PID.