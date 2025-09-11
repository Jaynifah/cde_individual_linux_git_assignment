#!/bin/bash

#creating new directory
mkdir -p json_and_csv

#moving all files to the new directory
mv *.csv *.json json_and_csv/

echo "All json and csv files have been moved"



