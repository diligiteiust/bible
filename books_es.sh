#!/opt/homebrew/bin/bash

declare -A books_es

books_es["Rdz"]="Génesis"
books_es["Wj"]="Éxodo"
books_es["Kpł"]="Levítico"
books_es["Lb"]="Números"
books_es["Pwt"]="Deuteronomio"
books_es["Joz"]="Josué"
books_es["Sdz"]="Jueces"
books_es["Rt"]="Rut"
books_es["1Sm"]="1 Samuel"
books_es["2Sm"]="2 Samuel"
books_es["1Krl"]="1 Reyes"
books_es["2Krl"]="2 Reyes"
books_es["1Krn"]="1 Crónicas"
books_es["2Krn"]="2 Crónicas"
books_es["Ezd"]="Esdras"
books_es["Ne"]="Nehemías"
books_es["Tb"]="Tobías"
books_es["Jdt"]="Judit"
books_es["Es"]="Ester"
books_es["1Mch"]="1 Macabeos"
books_es["2Mch"]="2 Macabeos"
books_es["Hi"]="Job"
books_es["Ps"]="Salmos"
books_es["Prz"]="Proverbios"
books_es["Koh"]="Eclesiastés"
books_es["Pnp"]="Cantar de los Cantares"
books_es["Mdr"]="Sabiduría"
books_es["Syr"]="Sirácides"
books_es["Iz"]="Isaías"
books_es["Jr"]="Jeremías"
books_es["Lm"]="Lamentaciones"
books_es["Ba"]="Baruc"
books_es["Ez"]="Ezequiel"
books_es["Dn"]="Daniel"
books_es["Oz"]="Oseas"
books_es["Jo"]="Joel"
books_es["Am"]="Amós"
books_es["Ab"]="Abdías"
books_es["Jon"]="Jonás"
books_es["Mi"]="Miqueas"
books_es["Na"]="Nahún"
books_es["Ha"]="Habacuc"
books_es["So"]="Sofonías"
books_es["Ag"]="Ageo"
books_es["Za"]="Zacarías"
books_es["Ml"]="Malaquías"
books_es["Mt"]="Mateo"
books_es["Mk"]="Marcos"
books_es["Łk"]="Lucas"
books_es["J"]="Juan"
books_es["Dz"]="Hechos de los Apóstoles"
books_es["Rz"]="Romanos"
books_es["1Kor"]="1 Corintios"
books_es["2Kor"]="2 Corintios"
books_es["Ga"]="Gálatas"
books_es["Ef"]="Efesios"
books_es["Flp"]="Filipenses"
books_es["Kol"]="Colosenses"
books_es["1Tes"]="1 Tesalonicenses"
books_es["2Tes"]="2 Tesalonicenses"
books_es["1Tm"]="1 Timoteo"
books_es["2Tm"]="2 Timoteo"
books_es["Tt"]="Tito"
books_es["Fil"]="Filemón"
books_es["Hbr"]="Hebreos"
books_es["Jk"]="Santiago"
books_es["1P"]="1 Pedro"
books_es["2P"]="2 Pedro"
books_es["1J"]="1 Juan"
books_es["2J"]="2 Juan"
books_es["3J"]="3 Juan"
books_es["Jd"]="Judas"
books_es["Ap"]="Apocalipsis (de Juan)"

gen_kotlin_books_es() {

# Generate kotlin map for the Spanish Bible books titles

[[ -z "$1" ]] && { echo "Kotlin filename as argument must be specified"; exit 1 ; }

# Generate kotlin map of sets with Bible books titles
echo "val books_es: Map<String, String> = mapOf(" > $1

for key in "${!books_es[@]}" ; do

  echo "  \"$key\" to \"${books_es[$key]}\"," >> $1

done

echo ")" >> $1

}