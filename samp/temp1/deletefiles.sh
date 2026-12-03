#!/bin/bash

USERID=$(id -u)
CHECK_ROOT(){
if [ $USERID -ne 0 ]
then    
    echo "You must be a root user to execute the script: exiting now"
    exit 1
fi 
}

VALIDATE(){
    if [ $1 -ne 0 ]
    then 
        echo "$2 ... failed: exiting now!"
        exit 1
    else 
        echo "$2 ... success!"
    fi
}

SOURCE_DIR="/home/ec2-user/app_logs"
LOGS_FOLDER="/var/log/shellscript_logs"
LOG_FILE=$(echo $0 | cut -d "." -f1)
TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)
LOG_FILE_NAME="$LOGS_FOLDER/$LOG_FILE-$TIMESTAMP.log"

CHECK_ROOT
echo "Script started executing at $TIMESTAMP" &>>$LOG_FILE_NAME

FILES_TO_DELETE=$(find $SOURCE_DIR -name "*.log" -mtime +14)
echo "Files to be deleted are: $FILES_TO_DELETE" &>>$LOG_FILE_NAME

while read -r file
do
    echo "Deleting files: $file" &>>$LOG_FILE_NAME
    rm -rf $file
    echo "Deleted files: $file" &>>$LOG_FILE_NAME
done <<< $FILES_TO_DELETE
