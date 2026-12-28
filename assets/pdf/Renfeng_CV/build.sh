#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PATH="/Library/TeX/texbin:$PATH"

# Some macOS Biber launchers cannot extract their universal executable.
# Use the installed native slice in a temporary directory when needed.
cv_tmp=$(mktemp -d "${TMPDIR:-/tmp}/renfeng-cv.XXXXXX")
trap 'rm -rf "$cv_tmp"' EXIT HUP INT TERM
if ! biber --version > "$cv_tmp/biber-check.log" 2>&1; then
    if [ "$(uname -s)" != Darwin ]; then
        cat "$cv_tmp/biber-check.log" >&2
        exit 1
    fi
    cv_lipo=/Library/Developer/CommandLineTools/usr/bin/lipo
    if [ ! -x "$cv_lipo" ]; then cv_lipo=/usr/bin/lipo; fi
    "$cv_lipo" "$(command -v biber)" -thin "$(uname -m)" -output "$cv_tmp/biber"
    chmod +x "$cv_tmp/biber"
    export CV_BIBER="$cv_tmp/biber"
fi

# Preserve an incompatible BibTeX result before rebuilding with Biber.
if [ -f cv-Renfeng.bbl ] && ! grep -q 'biblatex auxiliary file' cv-Renfeng.bbl; then
    mv cv-Renfeng.bbl cv-Renfeng.bbl.bibtex-backup
fi
latexmk -gg -interaction=nonstopmode -halt-on-error cv-Renfeng.tex
