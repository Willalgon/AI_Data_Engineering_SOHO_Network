#!/usr/bin/env bash
# Builds the final deliverable SOHO_GuillermoAlvarez.pdf (APA format)
# from SOHO_GuillermoAlvarez.md.
# Usage:  ./build.sh
set -euo pipefail
cd "$(dirname "$0")"

pandoc SOHO_GuillermoAlvarez.md \
  --from markdown \
  --pdf-engine=xelatex \
  --lua-filter=tools/apa.lua \
  --include-in-header=tools/apa-header.tex \
  --syntax-highlighting=monochrome \
  -o SOHO_GuillermoAlvarez.pdf
cp SOHO_GuillermoAlvarez.pdf ../SOHO_GuillermoAlvarez.pdf
echo "Done: $(pwd)/SOHO_GuillermoAlvarez.pdf"
