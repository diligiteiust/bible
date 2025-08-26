#!/opt/homebrew/bin/bash

declare -A books_pl

books_pl["Rdz"]="Księga Rodzaju"
books_pl["Wj"]="Księga Wyjścia"
books_pl["Kpł"]="Księga Kapłańska"
books_pl["Lb"]="Księga Liczb"
books_pl["Pwt"]="Księga Powtórzonego Prawa"
books_pl["Joz"]="Księga Jozuego"
books_pl["Sdz"]="Księga Sędziów"
books_pl["Rt"]="Księga Rut"
books_pl["1Sm"]="1 Księga Samuela"
books_pl["2Sm"]="2 Księga Samuela"
books_pl["1Krl"]="1 Księga Królewska"
books_pl["2Krl"]="2 Księga Królewska"
books_pl["1Krn"]="1 Księga Kronik"
books_pl["2Krn"]="2 Księga Kronik"
books_pl["Ezd"]="Księga Ezdrasza"
books_pl["Ne"]="Księga Nehemiasza"
books_pl["Tb"]="Księga Tobiasza"
books_pl["Jdt"]="Księga Judyty"
books_pl["Es"]="Księga Estery"
books_pl["1Mch"]="1 Księga Machabejska"
books_pl["2Mch"]="2 Księga Machabejska"
books_pl["Hi"]="Księga Hioba"
books_pl["Ps"]="Księga Psalmów"
books_pl["Prz"]="Księga Przysłów"
books_pl["Koh"]="Księga Koheleta (Eklezjastes)"
books_pl["Pnp"]="Księga Pieśni nad pieśniami"
books_pl["Mdr"]="Księga Mądrości"
books_pl["Syr"]="Mądrość Syracha (Eklezjastyk)"
books_pl["Iz"]="Księga Izajasza"
books_pl["Jr"]="Księga Jeremiasza"
books_pl["Lm"]="Lamentacje"
books_pl["Ba"]="Księga Barucha"
books_pl["Ez"]="Księga Ezechiela"
books_pl["Dn"]="Księga Daniela"
books_pl["Oz"]="Księga Ozeasza"
books_pl["Jo"]="Księga Joela"
books_pl["Am"]="Księga Amosa"
books_pl["Ab"]="Księga Abdiasza"
books_pl["Jon"]="Księga Jonasza"
books_pl["Mi"]="Księga Micheasza"
books_pl["Na"]="Księga Nahuma"
books_pl["Ha"]="Księga Habakuka"
books_pl["So"]="Księga Sofoniasza"
books_pl["Ag"]="Księga Aggeusza"
books_pl["Za"]="Księga Zachariasza"
books_pl["Ml"]="Księga Malachiasza"
books_pl["Mt"]="Ewangelia wg św. Mateusza"
books_pl["Mk"]="Ewangelia wg św. Marka"
books_pl["Łk"]="Ewangelia wg św. Łukasza"
books_pl["J"]="Ewangelia wg św. Jana"
books_pl["Dz"]="Dzieje Apostolskie"
books_pl["Rz"]="List św. Pawła Apostoła do Rzymian"
books_pl["1Kor"]="1 List św. Pawła Apostoła do Koryntian"
books_pl["2Kor"]="2 List św. Pawła Apostoła do Koryntian"
books_pl["Ga"]="List św. Pawła Apostoła do Galatów"
books_pl["Ef"]="List św. Pawła Apostoła do Efezjan"
books_pl["Flp"]="List św. Pawła Apostoła do Filipian"
books_pl["Kol"]="List św. Pawła Apostoła do Kolosan"
books_pl["1Tes"]="1 List św. Pawła Apostoła do Tesaloniczan"
books_pl["2Tes"]="2 List św. Pawła Apostoła do Tesaloniczan"
books_pl["1Tm"]="1 List św. Pawła Apostoła do Tymoteusza"
books_pl["2Tm"]="2 List św. Pawła Apostoła do Tymoteusza"
books_pl["Tt"]="List św. Pawła Apostoła do Tytusa"
books_pl["Fil"]="List św. Pawła Apostoła do Filemona"
books_pl["Hbr"]="List do Hebrajczyków"
books_pl["Jk"]="List św. Jakuba Apostoła"
books_pl["1P"]="1 List św. Piotra Apostoła"
books_pl["2P"]="2 List św. Piotra Apostoła"
books_pl["1J"]="1 List św. Jana Apostoła"
books_pl["2J"]="2 List św. Jana Apostoła"
books_pl["3J"]="3 List św. Jana Apostoła"
books_pl["Jd"]="List św. Judy Apostoła"
books_pl["Ap"]="Apokalipsa św. Jana Apostoła"

gen_kotlin_books_pl() {

# Generate kotlin map for the Polish Bible books titles

[[ -z "$1" ]] && { echo "Kotlin filename as argument must be specified"; exit 1 ; }

# Generate kotlin map of sets with Bible books titles
echo "val books_pl: Map<String, String> = mapOf(" > $1

for key in "${!books_pl[@]}" ; do

  echo "  \"$key\" to \"${books_pl[$key]}\"," >> $1

done

echo ")" >> $1

}