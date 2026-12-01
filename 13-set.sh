#!/bin/bash

set -e 
trap 'echo "error at $LINENO", command: $BASH_COMMAND"' ERR
echo "Hello World !!"
dfadshfklf     #error is showing error in terminal,not execute next line
echo "Continuing..."