#!/opt/homebrew/bin/bash

declare -A books_files

books_files["Rdz"]="genesis"
books_files["Wj"]="exodus"
books_files["Kpł"]="leviticus"
books_files["Lb"]="numeri"
books_files["Pwt"]="deuteronomium"
books_files["Joz"]="iosue"
books_files["Sdz"]="iudicum"
books_files["Rt"]="ruth"
books_files["1Sm"]="1samuelis"
books_files["2Sm"]="2samuelis"
books_files["1Krl"]="1regum"
books_files["2Krl"]="2regum"
books_files["1Krn"]="1paralipomenon"
books_files["2Krn"]="2paralipomenon"
books_files["Ezd"]="esdrae"
books_files["Ne"]="nehemiae"
books_files["Tb"]="tobiae"
books_files["Jdt"]="iudith"
books_files["Es"]="esther"
books_files["1Mch"]="1machabaeorum"
books_files["2Mch"]="2machabaeorum"
books_files["Hi"]="iob"
books_files["Ps"]="psalmi"
books_files["Prz"]="proverbia"
books_files["Koh"]="ecclesiastes"
books_files["Pnp"]="canticum"
books_files["Mdr"]="sapientia"
books_files["Syr"]="ecclesiasticus"
books_files["Iz"]="isaias"
books_files["Jr"]="ieremias"
books_files["Lm"]="lamentationes"
books_files["Ba"]="baruch"
books_files["Ez"]="ezechiel"
books_files["Dn"]="daniel"
books_files["Oz"]="osee"
books_files["Jo"]="ioel"
books_files["Am"]="amos"
books_files["Ab"]="abdias"
books_files["Jon"]="ionas"
books_files["Mi"]="michaeas"
books_files["Na"]="nahum"
books_files["Ha"]="habacuc"
books_files["So"]="sophonias"
books_files["Ag"]="aggaeus"
books_files["Za"]="zacharias"
books_files["Ml"]="malachias"
books_files["Mt"]="matthaeus"
books_files["Mk"]="marcus"
books_files["Łk"]="lucas"
books_files["J"]="ioannes"
books_files["Dz"]="actus"
books_files["Rz"]="romanos"
books_files["1Kor"]="1corinthios"
books_files["2Kor"]="2corinthios"
books_files["Ga"]="galatas"
books_files["Ef"]="ephesios"
books_files["Flp"]="philippenses"
books_files["Kol"]="colossenses"
books_files["1Tes"]="1thessalonicenses"
books_files["2Tes"]="2thessalonicenses"
books_files["1Tm"]="1timotheum"
books_files["2Tm"]="2timotheum"
books_files["Tt"]="titum"
books_files["Fil"]="philemonem"
books_files["Hbr"]="hebraeos"
books_files["Jk"]="iacobi"
books_files["1P"]="1petri"
books_files["2P"]="2petri"
books_files["1J"]="1ioannis"
books_files["2J"]="2ioannis"
books_files["3J"]="3ioannis"
books_files["Jd"]="iudae"
books_files["Ap"]="apocalypsis"

gen_kotlin_books_files() {

# Generate kotlin map for the Bible files

[[ -z "$1" ]] && { echo "Kotlin filename as argument must be specified"; exit 1 ; }

# Generate kotlin map of sets with Bible books files
echo "val books_files: Map<String, String> = mapOf(" > $1

for key in "${!books_files[@]}" ; do

  echo "  \"$key\" to \"${books_files[$key]}\"," >> $1

done

echo ")" >> $1

}