#!/bin/zsh

#THis will demonstrate how to use an external function in a script
echo "############################################"
echo "THIS MENU WAS GENERATED FROM AN EXTERNAL FUNCTION"
echo "############################################"

#We use the source command to call the mainMenu function from and external location

source mainMenu.sh
