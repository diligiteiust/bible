#!/opt/homebrew/bin/bash
# Convert source file with Bible content into
# YAML files for each book and each chapter with the
# following structure:
# Bible: shortname
#   shortname.yaml with basic info about the bible
#   book1: shortlatingname
#     shortlatingname.yaml with basic info about the book
#     chapter1: chapternumber.yaml with basic chapter/bible/book info and chapter verses
#     chatper2: chapternumber.yaml with basic chapter/bible/book info and chapter verses
#     .....
#   book2: shortlatingname
#     shortlatingname.yaml with basic info about the book
#     chapter1: chapternumber.yaml with basic chapter/bible/book info and chapter verses
#     chatper2: chapternumber.yaml with basic chapter/bible/book info and chapter verses
#     .....
#
# bible.yaml content:
#
# bible: shortname
# title: bible title in native language
# subtitle: bible subtitle in native language
# transcription: information about bible transcription
# lang: 2 letters language code
# language: full language name in native language
# source: source url or information where this bible is found
# books:
#  - book1_file
#  - book2_file
#  - ...
#
#
# book.yaml content:
#
# bible: shortname
# book: Latin book name
# title: book title in native language
# lang: 2 letters language code
# language: full language name in native language
# abbrev: comma separated list of book abbreviations in Latin, English, Polish, Spanish
# chapters:
#  - chapternumber
#  - chapternumber
#  - ...
#
#
# chapter.yaml content:
# bible: shortname
# book: Latin book name
# chapter: chapternumber
# lang: 2 letters language code
# language: full language name in native language
# lines:
#  "verse1": verse1text
#  "verse2": verse2text
#  ...
#
#
# $1 - source file


# Init bash variables
#set -x
SCRIPT_PATH=`dirname $0`
source $SCRIPT_PATH/books_en.sh
source $SCRIPT_PATH/books_es.sh
source $SCRIPT_PATH/books_la.sh
source $SCRIPT_PATH/books_pl.sh
source $SCRIPT_PATH/books_abbrev.sh
source $SCRIPT_PATH/books_files.sh

# Get comma separated list of all books from source JSON file
allBooksComma=`yq -o=c -I=0  'keys' $1`
# Convert the comma separated list into Bash array
IFS=',' read -r -a allBooks <<< "$allBooksComma"

BIBLE=`basename $1`
BIBLE="${BIBLE%.*}"
FOLDER=`echo $BIBLE | tr '[:upper:]' '[:lower:]'`
SRC_PATH=`dirname $1`

echo "Processing Bible: $BIBLE to folder: $FOLDER"

mkdir $FOLDER

# Create Bible master yaml file
yq -o=y ".bible = \"$BIBLE\"" $SRC_PATH/$BIBLE.yaml > $FOLDER/$BIBLE.yaml
echo "books:" >> $FOLDER/$BIBLE.yaml

LANG_CODE=`yq -o=y ".lang" $FOLDER/$BIBLE.yaml`
LANGUAGE_NAME=`yq -o=y ".language" $FOLDER/$BIBLE.yaml`

echo "Language code: $LANG_CODE"
echo "Language name: $LANGUAGE_NAME"

for book in "${allBooks[@]}" ; do
  src_book=$book
  echo "Book src: $book"
  book="${books_abbrev_rev[$book]}"
  echo "Book found: $book"

  BOOK_FILE="${books_files[$book]}"
  if [ -z "$BOOK_FILE" ] ; then
    echo "Book file not found: $BOOK_FILE"
    continue
  fi
  echo "Book file: $BOOK_FILE"
  BOOK_LA="${books_la[$book]}"
  echo "Book Latin title: $BOOK_LA"
  BOOK_ABBREV="${books_abbrev[$book]}"
  echo "Book abbrev: $BOOK_ABBREV"
  eval BOOK_TITLE=\${books_${LANG_CODE}[$book]}
  echo "Book native lang title: $BOOK_TITLE"

  mkdir -p $FOLDER/$BOOK_FILE
  # Generate book master yaml file
  yq -o=y -n ".bible = \"$BIBLE\" | .lang = \"$LANG_CODE\" | .language = \"$LANGUAGE_NAME\" | .book = \"$BOOK_LA\" | .abbrev = \"$BOOK_ABBREV\" | .title = \"$BOOK_TITLE\""  > $FOLDER/$BOOK_FILE/$BOOK_FILE.yaml
  echo "chapters:" >> $FOLDER/$BOOK_FILE/$BOOK_FILE.yaml

  # Add book to Bible master yaml file
  echo "  - $BOOK_FILE" >> $FOLDER/$BIBLE.yaml

  # Temp file with book content, before splitting into chapters
  yq -o=y ".$src_book" $1 > $FOLDER/$BOOK_FILE.yaml

  chaptersComma=`yq -o=c -I=0  'keys' $FOLDER/$BOOK_FILE.yaml`
  IFS=',' read -r -a chapters <<< "$chaptersComma"


  for chap in "${chapters[@]}" ; do
    echo "Book: $book, Chapter: $chap"
    echo "  - $chap" >> $FOLDER/$BOOK_FILE/$BOOK_FILE.yaml
    yq -o=y " .$chap | {\"verses\": .} " $FOLDER/$BOOK_FILE.yaml > $FOLDER/$BOOK_FILE/tmp$chap.yaml
    yq -o=y -n " .bible = \"$BIBLE\" | .lang = \"$LANG_CODE\" | .language = \"$LANGUAGE_NAME\" | .book = \"$BOOK_LA\" | .chapter = \"$chap\" "  > $FOLDER/$BOOK_FILE/head$chap.yaml
    cat $FOLDER/$BOOK_FILE/head$chap.yaml $FOLDER/$BOOK_FILE/tmp$chap.yaml > $FOLDER/$BOOK_FILE/$chap.yaml
    rm $FOLDER/$BOOK_FILE/tmp$chap.yaml $FOLDER/$BOOK_FILE/head$chap.yaml
  done

  rm $FOLDER/$BOOK_FILE.yaml

done
