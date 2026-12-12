#!/bin/bash

# Concatenate all Markdown files first, convert those to one PDF

cd ../../../arduino_foer_ungdomar/docs/scripts || echo "ERROR: Please run this script from the same folder as where it resides. Tip: 'cd scripts'" || exit 42

build_folder="build"

rm -rf "${build_folder}"
mkdir "${build_folder}"

if [ ! -d "${build_folder}" ]; then 
  echo "Error: failed to create build folder"
  exit 1
fi

cp ../kapitel/framsidor/*.* "${build_folder}"
cd $build_folder || exit 42

pandoc framsida_1.md -o ../../boecker/framsida_1.pdf --include-in-header=../front_page_header.tex
pandoc framsida_2.md -o ../../boecker/framsida_2.pdf --include-in-header=../front_page_header.tex
pandoc framsida_3.md -o ../../boecker/framsida_3.pdf --include-in-header=../front_page_header.tex
pandoc framsida_4.md -o ../../boecker/framsida_4.pdf --include-in-header=../front_page_header.tex
pandoc framsida_5.md -o ../../boecker/framsida_5.pdf --include-in-header=../front_page_header.tex
pandoc framsida_6.md -o ../../boecker/framsida_6.pdf --include-in-header=../front_page_header.tex
pandoc framsida_7.md -o ../../boecker/framsida_7.pdf --include-in-header=../front_page_header.tex
pandoc framsida_8.md -o ../../boecker/framsida_8.pdf --include-in-header=../front_page_header.tex
pandoc framsida_9.md -o ../../boecker/framsida_9.pdf --include-in-header=../front_page_header.tex
pandoc framsida_10.md -o ../../boecker/framsida_10.pdf --include-in-header=../front_page_header.tex
pandoc framsida_11.md -o ../../boecker/framsida_11.pdf --include-in-header=../front_page_header.tex
pandoc framsida_12.md -o ../../boecker/framsida_12.pdf --include-in-header=../front_page_header.tex
pandoc framsida_13.md -o ../../boecker/framsida_13.pdf --include-in-header=../front_page_header.tex
pandoc framsida_14.md -o ../../boecker/framsida_14.pdf --include-in-header=../front_page_header.tex
