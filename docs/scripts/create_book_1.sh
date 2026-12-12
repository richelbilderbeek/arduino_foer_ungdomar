#!/bin/bash
# Concatenate all Markdown files first, convert those to one PDF

cd ../../../arduino_foer_ungdomar/docs/scripts || echo "ERROR: Please run this script from the same folder as where it resides. Tip: 'cd scripts'" || exit 42

build_folder=build
book_number=1

rm -rf build
mkdir build

if [ ! -d ${build_folder} ]; then 
  echo "Error: failed to create build folder"
  exit 1
fi

cp ../kapitel/foerord/*.*                                  $build_folder; mv $build_folder/README.md $build_folder/README_00.md
cp ../kapitel/00_installera_arduino_iden/*.*               $build_folder; mv $build_folder/README.md $build_folder/README_01.md
cp ../kapitel/01_anvaendning_av_den_inbyggda_lysdioden/*.* $build_folder; mv $build_folder/README.md $build_folder/README_02.md
cp ../kapitel/02_anvaendning_av_en_multimeter/*.*          $build_folder; mv $build_folder/README.md $build_folder/README_03.md
cp ../kapitel/03_anslutning_av_en_lysdiod/*.*              $build_folder; mv $build_folder/README.md $build_folder/README_04.md

cp arduino_book_style.theme $build_folder

cd "${build_folder}" || exit 41

{ \
  cat README_00.md ; echo " " ; echo "\pagebreak" ; echo " "; \
  cat README_01.md ; echo " " ; echo "\pagebreak" ; echo " "; \
  cat README_02.md ; echo " " ; echo "\pagebreak" ; echo " "; \
  cat README_03.md ; echo " " ; echo "\pagebreak" ; echo " "; \
  cat README_04.md ; echo " " ; echo "\pagebreak" ; echo " "; \
} >> README.md

# Table of Content
# Code has highlights following the tango color scheme
# Thinner margin of 0.5 inch
# Do not cut code blocks
pandoc README.md -o book.pdf --toc --toc-depth=1 --highlight-style=arduino_book_style.theme -V geometry:margin=0.5in

cp book.pdf ../../books/book_${book_number}_without_front_page.pdf

cd ../../books || exit 42
pdfunite book_front_page_${book_number}.pdf book_${book_number}_without_front_page.pdf book_${book_number}.pdf

# Make booklet
bookletimposer -a book_${book_number}.pdf -o booklet_${book_number}.pdf

# Cleanup
rm book_${book_number}_without_front_page.pdf
