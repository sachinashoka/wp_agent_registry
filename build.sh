#!/usr/bin/env bash
set -e

mkdir -p build

if command -v latexmk >/dev/null 2>&1; then
  latexmk -pdf -outdir=build main.tex
else
  pdflatex -output-directory=build main.tex
  bibtex build/main || true
  pdflatex -output-directory=build main.tex
  pdflatex -output-directory=build main.tex
fi

echo "Build complete: build/main.pdf"
