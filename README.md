	ETL Process with Bash Scripting

A bash script 'myscript.sh' was used to extract, transform and load the  annual-enterprise-survey-2023-financial-year-provisional.csv file.

The file was downloaded, moved to a new folder, transformed by changing a column name and extracting specific columns into a new file called 2023-year-finance.csv. This file was also loaded int a new directory called 'Gold'.

The bash script was also used to check and ensure the files were saved in their corresponding folders.

This ETL process was automated by creating a cronjob to execute the script daily by 12pm, using the crontab -e command.


	Moving multiple .csv and .json files to a directory

Another bash script 'movefiles.sh' was created to move multiple files in .csv and .json command from one f=directory to another directory.

The goal of this script is to be able to move multiple files of the same format using a single command line.
	

	Competitor Analysis for CDE on Parch and Posey Database
		Exploratory Data Analysis

The goal of this exploratory analysis is to understand the behavior of Coredataengineer's competitor and provide actionable insights for CDE to implement in their own sales operations.


