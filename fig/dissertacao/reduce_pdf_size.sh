#!/bin/sh

# $1 desired output file name without extension
# The original file must be named $1_orig.pdf
output="$1"
gs -sDEVICE=pdfwrite -dCompatibilityLevel=1.5 -dPDFSETTINGS=/prepress -dNOPAUSE -dQUIET -dBATCH -sOutputFile="${output}.pdf" "${output}_orig.pdf"
