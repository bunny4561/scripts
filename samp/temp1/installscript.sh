#!/bin/bash

USERID=$(id -u)
if [ $USERID -ne 0 ]
then
    echo "You must be a root user to execute the script: exiting now!"
    exit 1
fi

dnf list installed mysql
if [ $? -ne 0 ]
then 
    dnf install mysql -y
    if [ $? -ne 0 ]
    then 
        echo "Installing mysql failed: exiting now!"
        exit 1
    else
        echo "Installing mysql success!"
    fi
else
    echo "Mysql is already installed!"
fi

dnf list installed git
if [ $? -ne 0 ]
then 
    dnf install git -y
    if [ $? -ne 0 ]
    then    
        echo "Installing git failed: eiting script now!"
        exit 1
    else
        echo "Installing git success!"
    fi
else
    echo "Git is alaready installed!"
fi
