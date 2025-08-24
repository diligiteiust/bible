#!/opt/homebrew/bin/bash

SRC_FILE=${1}

if [[ ! -f "$SRC_FILE" ]] ; then
  echo "Source file not found: $SRC_FILE"
  exit 1
fi

DEST_FILE="${SRC_FILE%.*}.yaml"

echo "name: Bible Reading Plan" > $DEST_FILE
echo "description: Bible Reading Plan" >> $DEST_FILE
echo "version: 1.0" >> $DEST_FILE
echo "source:" >> $DEST_FILE
echo "plan:" >> $DEST_FILE

del_col=":"
del_com=","
prev_line=""

# Loop through each line of the file
while IFS= read -r line || [[ -n "$line" ]]; do
    # Process the 'line' variable here
    echo "Processing line: $line"

    day=$(echo "$line" | cut -d"$del_col" -f1)
    day=$(echo "$day" | tr -d '[:space:]')
    echo "Day: $day"

    reading=$(echo "$line" | cut -d"$del_col" -f2)
    #reading=$(echo "$reading" | tr -d '[:space:]')
    echo "Reading: $reading"

    if [[ -n "$prev_line" ]] ; then
      prev_start=$(echo "$reading" | cut -d"$del_com" -f1)
      prev_end=$(echo "$reading" | cut -d"$del_com" -f2)
      prev_end=$(echo "$prev_end" | tr -d '[:space:]')
      echo "Prev end: $prev_end"
      prev_end=$(( $prev_end - 1))
      echo "    end: $prev_start, $prev_end" >> $DEST_FILE
    fi

    echo "  - type: dayreading" >> $DEST_FILE
    echo "    day: $day" >> $DEST_FILE
    echo "    start: $reading" >> $DEST_FILE

    prev_line="1"

done < "$SRC_FILE"
