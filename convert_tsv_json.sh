#!/opt/homebrew/bin/bash
# Convert TSV source file with Bible content
# into JSON format than can be further processed
# TSV file format:
# Book\tChapterNo\tVerseNo\tVerse Text


# Init bash variables
#set -x
SCRIPT_PATH=`dirname $0`
source $SCRIPT_PATH/books_en.sh
source $SCRIPT_PATH/books_es.sh
source $SCRIPT_PATH/books_la.sh
source $SCRIPT_PATH/books_pl.sh
source $SCRIPT_PATH/books_abbrev.sh
source $SCRIPT_PATH/books_files.sh

[[ -z "$1" ]] && { echo "Source TSV filename with bible content as argument must be specified"; exit 1 ; }
[[ -z "$2" ]] && { echo "Output JSON filename as argument must be specified"; exit 1 ; }

tsv_file="$1"
out_file="$2"

echo "{" > "$out_file"

old_book=""
old_chapter=""
comma=""

while IFS=$'\t' read -r -a columns; do
    # 'columns' is an array where each element is a field from the current line
    # Access fields using array indexing, e.g., ${columns[0]}, ${columns[1]}
    book=${columns[0]}
    book=${books_abbrev_rev[$book]}
    chapter=${columns[1]}
    verse=${columns[2]}
    text=${columns[3]}

    # Example: Print the first and third columns
    #echo "Book: ${book}, Chapter: ${chapter}, Verse: ${verse}, Text: ${text}"

    if [[ "$book" != "$old_book" ]]; then

        if [[ -z "$book" ]]; then
          echo "src_book: ${columns[0]}, Book: ${book}, old_book: ${old_book}, ${text}"
        fi

        if [[ -n "$old_book" ]]; then
            echo -e "\n        }" >> "$out_file"
            echo "    }," >> "$out_file"
        fi
        echo "    \"$book\": {" >> "$out_file"
        if [[ -n "$old_chapter" ]]; then
          echo "        \"$chapter\": {" >> "$out_file"
          old_chapter="$chapter"
        fi
        old_book="$book"
        comma=""
    fi
    if [[ "$chapter" != "$old_chapter" ]]; then
        if [[ -n "$old_chapter" ]]; then
            echo -e "\n        }," >> "$out_file"
        fi
        echo "        \"$chapter\": {" >> "$out_file"
        old_chapter="$chapter"
        comma=""
    fi

    echo "${comma}" >> "$out_file"
    echo -n "            \"$verse\": \"$text\"" >> "$out_file"
    comma=","

done < "$tsv_file"

echo -e "\n        }" >> "$out_file"

echo "    }" >> "$out_file"

echo "}" >> "$out_file"