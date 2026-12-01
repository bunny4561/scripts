#!/bin/bash

USERID=$(id -u)
if [ $USERID -ne 0 ]
then 
    echo "You must be a root user to execute the script: exiting now!"
    exit 1
fi

LOGS_FOLDER="/var/log/shellscript-logs"
LOG_FILE=$(echo $0 | cut -d "." -f1)
TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)
LOG_FILE_NAME="$LOGS_FOLDER/$LOG_FILE-$TIMESTAMP.log"

VALIDATE() {
    if [ $1 -ne 0 ]
    then 
        echo "$2 ........ failed: exiting script"
        exit 1
    else
        echo "$2 ........ success!"
    fi
}

echo "Script started executing at: $TIMESTAMP" &>>$LOG_FILE_NAME

for package in $@
do
    dnf list installed $package  
    if [ $? -ne 0 ]
    then 
        dnf install $package -y &>>$LOG_FILE_NAME
        VALIDATE $? "Installing $package"
    else
        echo "$package is already installed!"
    fi
done