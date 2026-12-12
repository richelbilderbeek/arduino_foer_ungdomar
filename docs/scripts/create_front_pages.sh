#!/bin/bash

# Create the front pages of the books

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

# Create the front pages of the books given as arguments,
# e.g. './create_front_pages.sh 1 3' creates the front pages of books 1 and 3.
# Without arguments, all front pages are created.
if [ $# -eq 0 ]; then
  book_numbers=$(seq 1 14)
else
  book_numbers="$*"
fi

for book_number in ${book_numbers}; do
  pandoc "front_page_${book_number}.md" -o "../../books/book_front_page_${book_number}.pdf" --include-in-header=front_page_header.tex || exit 43
done
