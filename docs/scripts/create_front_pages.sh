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

cp ../front_pages/*.* "${build_folder}"
cd $build_folder || exit 42

# Make the title and subtitle big. The cover image is shrunk a bit
# and the margins are narrower, so that everything fits on one page.
# This LaTeX header is created here and only lives in the build folder.
cat > front_page_header.tex <<'EOF_HEADER'
\makeatletter
\renewcommand\section{\@startsection{section}{1}{\z@}%
  {-2ex \@plus -1ex \@minus -.2ex}%
  {1.5ex \@plus .2ex}%
  {\normalfont\fontsize{40}{48}\selectfont\bfseries\raggedright\hyphenpenalty=10000}}
\def\maxheight{\ifdim\Gin@nat@height>0.5\textheight 0.5\textheight\else\Gin@nat@height\fi}
\makeatother
\usepackage{geometry}
\geometry{margin=1in}
EOF_HEADER

# Add today's date to the subtitle, e.g. '# Bok 1' becomes '# Bok 1, 2026-12-12'
today=$(date +%Y-%m-%d)
sed -i "s/^# Bok \([0-9]\+\)$/# Bok \1, ${today}/" front_page_*.md

pandoc front_page_1.md -o ../../books/book_front_page_1.pdf --include-in-header=front_page_header.tex
pandoc front_page_2.md -o ../../books/book_front_page_2.pdf --include-in-header=front_page_header.tex
pandoc front_page_3.md -o ../../books/book_front_page_3.pdf --include-in-header=front_page_header.tex
pandoc front_page_4.md -o ../../books/book_front_page_4.pdf --include-in-header=front_page_header.tex
pandoc front_page_5.md -o ../../books/book_front_page_5.pdf --include-in-header=front_page_header.tex
pandoc front_page_6.md -o ../../books/book_front_page_6.pdf --include-in-header=front_page_header.tex
pandoc front_page_7.md -o ../../books/book_front_page_7.pdf --include-in-header=front_page_header.tex
pandoc front_page_8.md -o ../../books/book_front_page_8.pdf --include-in-header=front_page_header.tex
pandoc front_page_9.md -o ../../books/book_front_page_9.pdf --include-in-header=front_page_header.tex
pandoc front_page_10.md -o ../../books/book_front_page_10.pdf --include-in-header=front_page_header.tex
pandoc front_page_11.md -o ../../books/book_front_page_11.pdf --include-in-header=front_page_header.tex
pandoc front_page_12.md -o ../../books/book_front_page_12.pdf --include-in-header=front_page_header.tex
pandoc front_page_13.md -o ../../books/book_front_page_13.pdf --include-in-header=front_page_header.tex
pandoc front_page_14.md -o ../../books/book_front_page_14.pdf --include-in-header=front_page_header.tex
