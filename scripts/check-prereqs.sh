#!/usr/bin/env bash
# Check the tools this jobhunt template needs. Exit 1 if something required is missing.
set -u
missing=0
check() {
  if command -v "$1" >/dev/null 2>&1; then
    echo "ok      $1"
  else
    echo "MISSING $1${2:+ ($2)}"
    missing=1
  fi
}

check xelatex "texlive-xetex"
check pdfinfo "poppler"
check pdftotext "poppler"
check git "git"

if fc-list 2>/dev/null | grep -qi ':Arial'; then
  echo "ok      font Arial"
else
  echo "MISSING font Arial (ttf-ms-fonts, or change \\setmainfont in the template)"
  missing=1
fi

if command -v xelatex >/dev/null 2>&1 && ! kpsewhich fontspec.sty >/dev/null 2>&1; then
  echo "MISSING fontspec.sty (texlive-latexextra)"
  missing=1
fi

if [ "$missing" -eq 0 ]; then
  echo "All required prerequisites found."
else
  echo "Install the missing items above. Optional: email MCP, no-ai-slop and copywriting agent skills."
fi
exit "$missing"
