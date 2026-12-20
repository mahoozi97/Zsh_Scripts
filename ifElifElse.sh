#!/bin/zsh

count=99

if [ $count -eq 100 ]; then
	echo "Count is 100"
elif [ $count -gt 100 ]; then
	echo "Count is greater than 100"
else
	echo "Count is not 100"
fi
