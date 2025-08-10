#!/opt/homebrew/bin/bash

allBooksComma=`yq -o=c -I=0  'keys' $1`
IFS=',' read -r -a allBooks <<< "$allBooksComma"

BIBLE=`basename $1`
BIBLE="${BIBLE%.*}"
FOLDER=`echo $BIBLE | tr '[:upper:]' '[:lower:]'`

echo "Processing Bible: $BIBLE to folder: $FOLDER"

mkdir $FOLDER

for book in "${allBooks[@]}" ; do
  echo "Book: $book"
  BOOK_FILE=`echo $book | tr '[:upper:]' '[:lower:]'`
  yq -o=y ".$book" $1 > $FOLDER/$BOOK_FILE.yaml

  chaptersComma=`yq -o=c -I=0  'keys' $FOLDER/$BOOK_FILE.yaml`
  IFS=',' read -r -a chapters <<< "$chaptersComma"

  mkdir -p $FOLDER/$BOOK_FILE

  for chap in "${chapters[@]}" ; do
    echo "Book: $book, Chapter: $chap"
    yq -o=y ".$chap | {\"lines\": .}" $FOLDER/$BOOK_FILE.yaml > $FOLDER/$BOOK_FILE/tmp$chap.yaml
    yq -o=y ".title = \"$book  $chap\" | .book = \"$book\" | .chapter = \"$chap\" | .ref = \"$book\"" ../$BIBLE.yaml > $FOLDER/$BOOK_FILE/head$chap.yaml
    cat $FOLDER/$BOOK_FILE/head$chap.yaml $FOLDER/$BOOK_FILE/tmp$chap.yaml > $FOLDER/$BOOK_FILE/$chap.yaml
    rm $FOLDER/$BOOK_FILE/tmp$chap.yaml $FOLDER/$BOOK_FILE/head$chap.yaml
  done

  rm $FOLDER/$BOOK_FILE.yaml

  exit 0
done
