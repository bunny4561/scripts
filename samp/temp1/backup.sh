#!/bin/bash

SOURCE_DIR=$1
DEST_DIR=$2
DAYS=${3:-14}  #if user not providing number of days, we are taking default as 14 days

LOG_FOLDER="/home/ec2-user/shellscript-logs"
LOG_FILE=$(echo $0 | cut -d "." -f1)
TIMESTAMP=$(date +%Y-%m-%d-%H-%M-%S)
LOG_FILE_NAME="$LOG_FOLDER/$LOG_FILE-$TIMESTAMP.log"

echo "Script started executing at: $TIMESTAMP"

if [ $# -lt 2 ]
then    
    echo "USAGE like:: script_name.sh <SOURCE_DIRECTORY> <DESTINATION_DIRECTORY> <DAYS(OPTIONAL)>"
    exit 1
fi

if [ ! -d "$SOURCE_DIR" ]
then
    echo "Entered Source directory doesn't exists"
    exit 1
fi

if [ ! -d "$DEST_DIR" ]
then
    echo "Entered destination directory doesn't exists"
    exit 1
fi

FILES=$(find $SOURCE_DIR -name "*.log" -mtime +$DAYS)

if [ -n "$FILES" ]
then
    echo "Files are :$FILES"
    ZIP_FILE="$DEST_DIR/app-logs-$TIMESTAMP.zip"
    find $SOURCE_DIR -name "*.log" -mtime +$DAYS | zip -@ "$ZIP_FILE"
    if [ -f "$ZIP_FILE" ]
    then    
        echo "Successfully created zip files older than $DAYS"
        while read -r filepath
        do
            echo "Files which are going to be deleted are: $filepath"
            rm -rf $filepath
            echo "After deleting files are : $filepath"
        done <<< $FILES
    else 
        echo "Creating zip files failed"
        exit 1
    fi
else
    echo "No files found older than $DAYS"
fi