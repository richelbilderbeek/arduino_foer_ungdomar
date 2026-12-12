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

cp ../kapitel/foerord/*.* $build_folder           ; mv $build_folder/README.md $build_folder/README_00.md
cp ../kapitel/13_servo_serial/*.* $build_folder   ; mv $build_folder/README.md $build_folder/README_01.md
cp ../kapitel/14_servo_potmeter/*.* $build_folder ; mv $build_folder/README.md $build_folder/README_02.md
cp ../kapitel/15_servo_fsr/*.* $build_folder      ; mv $build_folder/README.md $build_folder/README_03.md
cp ../kapitel/16_servos/*.* $build_folder         ; mv $build_folder/README.md $build_folder/README_04.md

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

cp book.pdf ../../books/book_4_without_front_page.pdf

cd ../../books || exit 42
pdfunite book_front_page_4.pdf book_4_without_front_page.pdf book_4.pdf

# Make booklet
bookletimposer -a book_4.pdf -o booklet_4.pdf

# Cleanup
rm book_4_without_front_page.pdf

