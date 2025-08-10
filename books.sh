#!/opt/homebrew/bin/bash

books=("Rdz" "Wj" "Kpł" "Lb" "Pwt" "Joz" "Sdz" "Rt" "1Sm" "2Sm" "1Krl" "2Krl" "1Krn" "2Krn" "Ezd"
       "Ne" "Tb" "Jdt" "Es" "1Mch" "2Mch" "Hi" "Ps" "Prz" "Koh" "Pnp" "Mdr" "Syr" "Iz" "Jr" "Lm" "Ba" "Ez" "Dn"
       "Oz" "Jo" "Am" "Ab" "Jon" "Mi" "Na" "Ha" "So" "Ag" "Za" "Ml" "Mt" "Mk" "Łk"
       "J" "Dz" "Rz" "1Kor" "2Kor" "Ga" "Ef" "Flp" "Kol" "1Tes" "2Tes" "1Tm" "2Tm" "Tt" "Fil" "Hbr"
       "Jk" "1P" "2P" "1J" "2J" "3J" "Jd" "Ap" "PsSyr" "Mns" "3Ezd" )

if [[ -n "$1" ]]; then
  echo "Generating template for language: $1"
  LAN_BOOKS="books_$1"
  echo -e "#!/opt/homebrew/bin/bash\n" > ${LAN_BOOKS}.sh
  echo -e "declare -A ${LAN_BOOKS}\n" >> "${LAN_BOOKS}".sh
  for book in "${books[@]}"; do
    val=""
    if [[ -n "$2" ]]; then val="$book"; fi
    echo -e "${LAN_BOOKS}[\"$book\"]=\"$val\"" >> "${LAN_BOOKS}".sh
  done
fi