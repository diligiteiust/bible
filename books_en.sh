#!/opt/homebrew/bin/bash

declare -A books_en

books_en["Rdz"]="Genesis"
books_en["Wj"]="Exodus"
books_en["Kpł"]="Leviticus"
books_en["Lb"]="Numbers"
books_en["Pwt"]="Deuteronomy"
books_en["Joz"]="Joshua"
books_en["Sdz"]="Judges"
books_en["Rt"]="Ruth"
books_en["1Sm"]="1 Samuel"
books_en["2Sm"]="2 Samuel"
books_en["1Krl"]="1 Kings"
books_en["2Krl"]="2 Kings"
books_en["1Krn"]="1 Chronicles"
books_en["2Krn"]="2 Chronicles"
books_en["Ezd"]="Ezra"
books_en["Ne"]="Nehemiah"
books_en["Tb"]="Tobit"
books_en["Jdt"]="Judith"
books_en["Es"]="Esther"
books_en["1Mch"]="1 Maccabees"
books_en["2Mch"]="2 Maccabees"
books_en["Hi"]="Job"
books_en["Ps"]="Psalms"
books_en["Prz"]="Proverbs"
books_en["Koh"]="Ecclesiastes"
books_en["Pnp"]="Song of Songs"
books_en["Mdr"]="Wisdom"
books_en["Syr"]="Sirach"
books_en["Iz"]="Isaiah"
books_en["Jr"]="Jeremiah"
books_en["Lm"]="Lamentations"
books_en["Ba"]="Baruch"
books_en["Ez"]="Ezekiel"
books_en["Dn"]="Daniel"
books_en["Oz"]="Hosea"
books_en["Jo"]="Joel"
books_en["Am"]="Amos"
books_en["Ab"]="Obadiah"
books_en["Jon"]="Jonah"
books_en["Mi"]="Micah"
books_en["Na"]="Nahum"
books_en["Ha"]="Habakkuk"
books_en["So"]="Zephaniah"
books_en["Ag"]="Haggai"
books_en["Za"]="Zechariah"
books_en["Ml"]="Malachi"
books_en["Mt"]="Matthew"
books_en["Mk"]="Mark"
books_en["Łk"]="Luke"
books_en["J"]="John"
books_en["Dz"]="Acts of the Apostles"
books_en["Rz"]="Romans"
books_en["1Kor"]="1 Corinthians"
books_en["2Kor"]="2 Corinthians"
books_en["Ga"]="Galatians"
books_en["Ef"]="Ephesians"
books_en["Flp"]="Philippians"
books_en["Kol"]="Colossians"
books_en["1Tes"]="1 Thessalonians"
books_en["2Tes"]="2 Thessalonians"
books_en["1Tm"]="1 Timothy"
books_en["2Tm"]="2 Timothy"
books_en["Tt"]="Titus"
books_en["Fil"]="Philemon"
books_en["Hbr"]="Hebrews"
books_en["Jk"]="James"
books_en["1P"]="1 Peter"
books_en["2P"]="2 Peter"
books_en["1J"]="1 John"
books_en["2J"]="2 John"
books_en["3J"]="3 John"
books_en["Jd"]="Jude"
books_en["Ap"]="Apocalypse"

gen_kotlin_books_en() {
# Generate kotlin map for the English Bible books titles

[[ -z "$1" ]] && { echo "Kotlin filename as argument must be specified"; exit 1 ; }

# Generate kotlin map of sets with Bible books titles
echo "val books_en: Map<String, String> = mapOf(" > $1

for key in "${!books_en[@]}" ; do

  echo "  \"$key\" to \"${books_en[$key]}\"," >> $1

done

echo ")" >> $1

}