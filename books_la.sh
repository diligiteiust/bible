#!/opt/homebrew/bin/bash

declare -A books_la

books_la["Rdz"]="Genesis"
books_la["Wj"]="Exodus"
books_la["Kpł"]="Leviticus"
books_la["Lb"]="Numeri"
books_la["Pwt"]="Deuteronomium"
books_la["Joz"]="Iosue"
books_la["Sdz"]="Iudicum"
books_la["Rt"]="Ruth"
books_la["1Sm"]="I Samuelis"
books_la["2Sm"]="II Samuelis"
books_la["1Krl"]="I Regum"
books_la["2Krl"]="II Regum"
books_la["1Krn"]="I Paralipomenon"
books_la["2Krn"]="II Paralipomenon"
books_la["Ezd"]="Esdrae"
books_la["Ne"]="Nehemiae"
books_la["Tb"]="Tobiae"
books_la["Jdt"]="Iudith"
books_la["Es"]="Esther"
books_la["1Mch"]="I Machabaeorum"
books_la["2Mch"]="II Machabaeorum"
books_la["Hi"]="Iob"
books_la["Ps"]="Psalmi"
books_la["Prz"]="Proverbia"
books_la["Koh"]="Ecclesiastes"
books_la["Pnp"]="Canticum Canticorum"
books_la["Mdr"]="Sapientia"
books_la["Syr"]="Ecclesiasticus"
books_la["Iz"]="Isaias"
books_la["Jr"]="Ieremias"
books_la["Lm"]="Lamentationes"
books_la["Ba"]="Baruch"
books_la["Ez"]="Ezechiel"
books_la["Dn"]="Daniel"
books_la["Oz"]="Osee"
books_la["Jo"]="Ioel"
books_la["Am"]="Amos"
books_la["Ab"]="Abdias"
books_la["Jon"]="Ionas"
books_la["Mi"]="Michaeas"
books_la["Na"]="Nahum"
books_la["Ha"]="Habacuc"
books_la["So"]="Sophonias"
books_la["Ag"]="Aggaeus"
books_la["Za"]="Zacharias"
books_la["Ml"]="Malachias"
books_la["Mt"]="Matthaeus"
books_la["Mk"]="Marcus"
books_la["Łk"]="Lucas"
books_la["J"]="Ioannes"
books_la["Dz"]="Actus Apostolorum"
books_la["Rz"]="ad Romanos"
books_la["1Kor"]="ad Corinthios I"
books_la["2Kor"]="ad Corinthios II"
books_la["Ga"]="ad Galatas"
books_la["Ef"]="ad Ephesios"
books_la["Flp"]="ad Philippenses"
books_la["Kol"]="ad Colossenses"
books_la["1Tes"]="ad Thessalonicenses I"
books_la["2Tes"]="ad Thessalonicenses II"
books_la["1Tm"]="ad Timotheum I"
books_la["2Tm"]="ad Timotheum II"
books_la["Tt"]="ad Titum"
books_la["Fil"]="ad Philemonem"
books_la["Hbr"]="ad Hebraeos"
books_la["Jk"]="Iacobi"
books_la["1P"]="I Petri"
books_la["2P"]="II Petri"
books_la["1J"]="I Ioannis"
books_la["2J"]="II Ioannis"
books_la["3J"]="III Ioannis"
books_la["Jd"]="Iudae"
books_la["Ap"]="Apocalypsis"

gen_kotlin_books_la() {

# Generate kotlin map for the Latin Bible books titles

[[ -z "$1" ]] && { echo "Kotlin filename as argument must be specified"; exit 1 ; }

# Generate kotlin map of sets with Bible books titles
echo "val books_la: Map<String, String> = mapOf(" > $1

for key in "${!books_la[@]}" ; do

  echo "  \"$key\" to \"${books_la[$key]}\"," >> $1

done

echo ")" >> $1

}