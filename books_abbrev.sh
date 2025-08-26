#!/opt/homebrew/bin/bash

declare -A books_abbrev

books_abbrev["Rdz"]="Rdz,Gen,Ge,Gn,Gén"
books_abbrev["Wj"]="Wj,Exod,Ex,Éxod,Éx,Exo"
books_abbrev["Kpł"]="Kpł,Lev,Lv,Le"
books_abbrev["Lb"]="Lb,Num,Nm,Nu,Núm"
books_abbrev["Pwt"]="Pwt,Deut,Dt,De,Du,Deu"
books_abbrev["Joz"]="Joz,Josh,Jos,Ios"
books_abbrev["Sdz"]="Sdz,Judg,Jdg,Jgs,Jue,Jc,Idc"
books_abbrev["Rt"]="Rt,Ruth,Ru,Rut"
books_abbrev["1Sm"]="1Sm,1 Sam,1Sm,1Sa,1 Sm"
books_abbrev["2Sm"]="2Sm,2 Sam,2Sm,2Sa,2 Sm"
books_abbrev["1Krl"]="1Krl,1 Kgs,1Kg,1Ki,1 Rey,1 Re,1Rg,1 Krl"
books_abbrev["2Krl"]="2Krl,2 Kgs,2Kg,2Ki,2 Rey,2 Re,2Rg,2 Krl"
books_abbrev["1Krn"]="1Krn,1 Chr,1 Chron,1Ch,1 Cró,1 Cr,1Par,1 Krn"
books_abbrev["2Krn"]="2Krn,2 Chr,2 Chron,2Ch,2 Cró,2 Cr,2Par,2 Krn"
books_abbrev["Ezd"]="Ezd,Ezra,Ezr,Esd,Es,Esr"
books_abbrev["Ne"]="Ne,Neh"
books_abbrev["Tb"]="Tb,Tob"
books_abbrev["Jdt"]="Jdt,Jth,Idt"
books_abbrev["Es"]="Es,Est,Esth"
books_abbrev["1Mch"]="1Mch,1 Macc,1Mc,1Ma,1 Mac,1Mcc,1 Mch"
books_abbrev["2Mch"]="2Mch,2 Macc,2Mc,2Ma,2 Mac,2Mcc,2 Mch"
books_abbrev["Hi"]="Hi,Job,Jb,Iob"
books_abbrev["Ps"]="Ps,Pss,Sal"
books_abbrev["Prz"]="Prz,Prov,Prv,Pr,Pro"
books_abbrev["Koh"]="Koh,Eccl,Eccles,Ec,Ecl,Qoh"
books_abbrev["Pnp"]="Pnp,Song,SS,So,Sg,Cant,Can,Ct"
books_abbrev["Mdr"]="Mdr,Wis,Ws,Sab,Sap"
books_abbrev["Syr"]="Syr,Sir,Si,Ecclus,Eclo"
books_abbrev["Iz"]="Iz,Isa,Is"
books_abbrev["Jr"]="Jr,Jer,Je,Ir"
books_abbrev["Lm"]="Lm,Lam,La"
books_abbrev["Ba"]="Ba,Bar"
books_abbrev["Ez"]="Ez,Ezek,Ezk"
books_abbrev["Dn"]="Dn,Dan,Da"
books_abbrev["Oz"]="Oz,Hos,Ho,Os"
books_abbrev["Jo"]="Jo,Joel,Joe,Jl,Ioel"
books_abbrev["Am"]="Am,Amos"
books_abbrev["Ab"]="Ab,Obad,Ob,Abd"
books_abbrev["Jon"]="Jon,Jonah,Ion"
books_abbrev["Mi"]="Mi,Mic,Miq,Mch"
books_abbrev["Na"]="Na,Nah"
books_abbrev["Ha"]="Ha,Hab,Hb"
books_abbrev["So"]="So,Zeph,Zep,Sof,Soph"
books_abbrev["Ag"]="Ag,Hag,Hg,Agg"
books_abbrev["Za"]="Za,Zech,Zec,Zac,Zach"
books_abbrev["Ml"]="Ml,Mal"
books_abbrev["Mt"]="Mt,Matt,Mat"
books_abbrev["Mk"]="Mk,Mark,Mar,Mc"
books_abbrev["Łk"]="Łk,Luke,Lk,Lu,Luc,Lc"
books_abbrev["J"]="J,John,Jn,Juan,Io"
books_abbrev["Dz"]="Dz,Acts,Ac,Hech,Hch,He,Act"
books_abbrev["Rz"]="Rz,Rom,Rm,Ro"
books_abbrev["1Kor"]="1Kor,1 Cor,1 Co,1C,1Cor,1 Kor"
books_abbrev["2Kor"]="2Kor,2 Cor,2 Co,2C,2Cor,2 Kor"
books_abbrev["Ga"]="Ga,Gal,Gál"
books_abbrev["Ef"]="Ef,Eph,Ep,Efes"
books_abbrev["Flp"]="Flp,Phil,Php,Fil,Phlp"
books_abbrev["Kol"]="Kol,Col,Co"
books_abbrev["1Tes"]="1Tes,1 Thess,1 Thes,1Th,1 Tes,1Thes,1 Tes"
books_abbrev["2Tes"]="2Tes,2 Thess,2 Thes,2Th,2 Tes,2Thes,2 Tes"
books_abbrev["1Tm"]="1Tm,1 Tim,1 Tm,1 Ti,1T,1Tim,1 Tm"
books_abbrev["2Tm"]="2Tm,2 Tim,2 Tm,2 Ti,2T,2Tim,2 Tm"
books_abbrev["Tt"]="Tt,Titus,Tit,Ti"
books_abbrev["Fil"]="Fil,Phlm,Philem,Phm,Filem,Flm"
books_abbrev["Hbr"]="Hbr,Heb,He"
books_abbrev["Jk"]="Jk,Jas,Ja,Sant,Stgo,St,Iac"
books_abbrev["1P"]="1P,1 Pet,1 Pt,1 Pe,1Ptr,1 P"
books_abbrev["2P"]="2P,2 Pet,2 Pt,2 Pe,2Ptr,2 P"
books_abbrev["1J"]="1J,1 John,1 Jn,1 Jo,1Io,1 J"
books_abbrev["2J"]="2J,2 John,2 Jn,2 Jo,2Io,2 J"
books_abbrev["3J"]="3J,3 John,3 Jn,3 Jo,3Io,3 J"
books_abbrev["Jd"]="Jd,Jude,Ju,Jds,Jud,Iud"
books_abbrev["Ap"]="Ap,Rev,Re,Rv,Apoc,Apc"

gen_kotlin_books_abbrev() {

# Geberate kotlin maps of sets
delimiter=","
# Save the current IFS
OIFS=$IFS
# Set IFS to the delimiter
IFS=$delimiter

[[ -z "$1" ]] && { echo "Kotlin filename as argument must be specified"; exit 1 ; }

# Generate kotlin map of sets with Bible books abbreviations
echo " val books_abbrev: Map<String, Set<String>> = mapOf(" > $1

for key in "${!books_abbrev[@]}" ; do

  echo -n "  \"$key\" to setOf(" >> $1

  read -ra abbrev_array <<< "${books_abbrev[$key]}"
  mapset=""
  for abbrev in "${abbrev_array[@]}" ; do
    mapset="${mapset}\"$abbrev\","
  done
  mapset="${mapset%?}"

  echo "${mapset})," >> $1

done

echo ")" >> $1

echo -e "\n\n"

# Generate reverse mapping from abbreviations to a book
echo "val books_abbrev_rev: Map<String, String> = mapOf(" >> $1

for key in "${!books_abbrev[@]}" ; do

  read -ra abbrev_array <<< "${books_abbrev[$key]}"
  for abbrev in "${abbrev_array[@]}" ; do
    echo "  \"$abbrev\" to \"$key\"," >> $1
    #mapset="${mapset}\"$abbrev\","
  done

done

echo ")" >> $1

# Restore IFS to its default value
IFS=$OIFS

}