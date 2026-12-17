#!/usr/bin/env zsh

# Make the PDF files reproducible. The same sources then give the same bytes in each PDF file,
# and the pre-commit hook that runs this script does not see a modified file.
# The date in each PDF file is the time of the last change to one of the source files of the CV.
zmodload -F zsh/stat b:zstat
newest_source=((cv-lukeshingles|cv-lukeshingles-software|structure).tex(om[1]))
export SOURCE_DATE_EPOCH=$(zstat +mtime -- $newest_source)

# The simulation version (the default version)
latexmk -xelatex cv-lukeshingles
# The software version, from the same source
latexmk -xelatex cv-lukeshingles-software
latexmk publications-lukeshingles

#"/System/Library/Automator/Combine PDF Pages.action/Contents/MacOS/join" -o shingles-cv-publist.pdf cv-lukeshingles.pdf publications-lukeshingles.pdf

gs -dNOPAUSE -sDEVICE=pdfwrite -sOUTPUTFILE=shingles-cv-publist.pdf -dBATCH cv-lukeshingles.pdf publications-lukeshingles.pdf

rm -f *.log *.aux *.out
