#!/bin/bash

echo "Enter Number1: "
read NUM1
echo "Enter Number2: "
read NUM2
TIMESTAMP=$(date)
SUM=$(($NUM1+$NUM2))
echo "Script executed at : $TIMESTAMP"
echo "Sum of entered two numbers are: $SUM"
