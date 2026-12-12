#!/bin/bash

# Concatenate all Markdown files first, convert those to one PDF

build_folder=build
#echo $build_folder

rm -rf build
mkdir build

if [ ! -d $build_folder ]; then 
  echo "Error: failed to create build folder"
  exit 1
fi

cp ../kapitel/foerord/*.* $build_folder                                 ; mv $build_folder/README.md $build_folder/README_00.md
cp ../kapitel/17_enkel_melodi/*.* $build_folder                         ; mv $build_folder/README.md $build_folder/README_01.md
cp ../kapitel/18_7_stift_piano/*.* $build_folder                        ; mv $build_folder/README.md $build_folder/README_02.md
cp ../kapitel/19_1_stift_7_parallella_motstaand_piano/*.* $build_folder ; mv $build_folder/README.md $build_folder/README_03.md
cp ../kapitel/20_1_stift_7_motstaand_in_serie_piano/*.* $build_folder   ; mv $build_folder/README.md $build_folder/README_04.md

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

cp book.pdf ../../books/book_5_without_front_page.pdf

cd ../../books || exit 42
pdfunite book_front_page_5.pdf book_5_without_front_page.pdf book_5.pdf

# Make booklet
bookletimposer -a book_5.pdf -o booklet_5.pdf

# Cleanup
rm book_5_without_front_page.pdf

