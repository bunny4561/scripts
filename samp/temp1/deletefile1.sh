#!/bin/bash

SOURCE_DIR="/home/ec2-user/app-logs"
LOG_FOLDER="/home/ec2-user/shellscript-logs"
LOG_FILE=$(echo $0 | cut -d "." -f1)
TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)
LOG_FILE_NAME="$LOG_FOLDER/$LOG_FILE-$TIMESTAMP.log"

echo "Script started executing at $TIMESTAMP" &>>$LOG_FILE_NAME

FILES_TO_DELETE=$(find $SOURCE_DIR -name "*.log" -mtime +14)
echo "Files to be deleted are: $FILES_TO_DELETE"

while read -r file
do
    echo "Deleting files: $file" &>>$LOG_FILE_NAME
    rm -rf $file
    echo "Deleted files: $file"
done <<< $FILES_TO_DELETE