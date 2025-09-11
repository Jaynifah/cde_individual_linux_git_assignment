#!/bin/bash

DB_NAME="posey"
DB_USER="postgres"

for item in "/OneDrive/Desktop/Data Engineering/posey/"*.csv; do

table_name=$(basename "$item" .csv)

echo "Loading $item into $table_name ..."

psql -U "$DB_USER" -d "$DB_NAME" -c "\copy $table_name FROM '$item' DELIMETER ',' CSV HEADER"
done
