#!/usr/bin/env zsh

# The simulation version (the default version)
latexmk -xelatex cv-lukeshingles
# The software version, from the same source
latexmk -xelatex cv-lukeshingles-software
latexmk publications-lukeshingles

#"/System/Library/Automator/Combine PDF Pages.action/Contents/MacOS/join" -o shingles-cv-publist.pdf cv-lukeshingles.pdf publications-lukeshingles.pdf

gs -dNOPAUSE -sDEVICE=pdfwrite -sOUTPUTFILE=shingles-cv-publist.pdf -dBATCH cv-lukeshingles.pdf publications-lukeshingles.pdf

rm -f *.log *.aux *.out
