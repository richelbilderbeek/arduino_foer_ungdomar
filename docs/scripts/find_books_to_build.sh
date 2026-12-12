#!/bin/bash
#
# Find the books that need to be built again,
# because something they use changed since the given commit.
#
# Usage, from the 'docs/scripts' folder:
#
#   ./find_books_to_build.sh [commit]
#
# Writes the book names, one per line, e.g. '1' for 'create_book_1.sh'.
#
# A book needs to be built again if one of these changed:
#
# - a chapter folder that its 'create_book_[name].sh' script copies
# - its 'create_book_[name].sh' script
# - its front page, i.e. 'docs/front_pages/front_page_[name].md' or '.png'
#
# All books are built if:
#
# - no commit is given, or the commit is unknown
# - a file used by all books changed,
#   e.g. 'create_front_pages.sh' or the book style

previous_commit=$1

all_book_scripts=$(find . -maxdepth 1 -name 'create_book_*.sh' ! -name 'create_book_x*' ! -name '*_old.sh' | sort --version-sort)

show_all_books() {
  for book_script in ${all_book_scripts}; do
    book_name=$(basename "${book_script}" .sh)
    echo "${book_name#create_book_}"
  done
}

if [ -z "${previous_commit}" ] || ! git cat-file -e "${previous_commit}^{commit}" 2>/dev/null; then
  show_all_books
  exit 0
fi

changed_files=$(git diff --name-only "${previous_commit}" HEAD -- "$(git rev-parse --show-toplevel)")

shared_files_pattern='^(docs/scripts/create_front_pages\.sh|docs/scripts/find_books_to_build\.sh|docs/scripts/.*\.theme|\.github/workflows/build_pdfs\.yaml)$'
if echo "${changed_files}" | grep --quiet --extended-regexp "${shared_files_pattern}"; then
  show_all_books
  exit 0
fi

for book_script in ${all_book_scripts}; do
  book_name=$(basename "${book_script}" .sh)
  book_name=${book_name#create_book_}

  # The files of this book, as regular expressions
  book_files=("^docs/scripts/create_book_${book_name}\.sh$" "^docs/front_pages/front_page_${book_name}\.(md|png)$")

  # The chapter folders this book copies, e.g. from
  # 'cp ../kapitel/foerord/*.* $build_folder' this is 'docs/kapitel/foerord/'.
  # Lines that are commented out are ignored.
  chapter_folders=$(grep --only-matching --extended-regexp '^cp \.\./[^ ]+/' "${book_script}" | sed 's#^cp \.\./#docs/#')
  for chapter_folder in ${chapter_folders}; do
    book_files+=("^${chapter_folder}")
  done

  for book_file in "${book_files[@]}"; do
    if echo "${changed_files}" | grep --quiet --extended-regexp "${book_file}"; then
      echo "${book_name}"
      break
    fi
  done
done
