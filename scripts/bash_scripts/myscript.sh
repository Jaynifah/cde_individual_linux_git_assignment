#!/bin/bash

## Confirming that file was saved in to the raw directory
if [-e "raw/annual-enterprise-survey-2023-financial-year-provisional.csv"]; then
	echo "File is saved"
else
	echo "File is not saved"
fi

## Renaming the Variable_code column
sed 's/Variable_code/varaiable_code/' annual-enterprise-survey-2023-financial-year-provisional.csv

## Selecting specific columns
awk -F',' '{print $1, $9, $5, $6}' annual-enterprise-survey-2023-financial-year-provisional.csv > 2023_year_finance.csv

#creating new folder
mkdir -p Transformed

#moving file to Transformed folder
mv 2023_year_finance.csv Transformed/

#confirming it was loaded
if [ -e "Transformed/2023_year_finance.csv" ]; then
	echo "File has been saved"
else
	echo "File has not been saved"
fi

#Loading into a new directory
mkdir -p Gold
cp Transformed/2023_year_finance.csv Gold/

#cd Gold

#confirming it was loaded
if [ -e "Gold/2023_year_finance.csv" ]; then
        echo "File has been saved"
else
        echo "File has not been saved"
fi

#cron job enabled
#current date and time added to file
echo "Current Date and Time: $(date)" 


