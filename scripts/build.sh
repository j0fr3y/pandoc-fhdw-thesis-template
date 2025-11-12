#!/usr/bin/env bash
set -euo pipefail

# Build script for Pandoc-based thesis with structured chapters
OUT_DIR=build
mkdir -p "$OUT_DIR"

# Output file
OUTPUT="$OUT_DIR/thesis.pdf"

# Metadata and bibliography
METADATA="metadata.yaml"
BIB="references.bib"
CSL="apa.csl"
TEMPLATE="template.tex"

# Input files in order (metadata first, then front matter, chapters, appendix)
INPUT_FILES=(
  "$METADATA"
  front-matter/abstract.md
  chapters/01-einleitung.md
  chapters/02-grundlagen.md
  chapters/03-methodik.md
  chapters/04-ergebnisse.md
  chapters/05-diskussion.md
  chapters/06-fazit.md
  appendix/A-technische-details.md
  appendix/B-materialien.md
  appendix/bibliography-header.md
)

# Pandoc arguments
ARGS=(
  --from markdown+citations
  --pdf-engine=xelatex
  --citeproc
  --number-sections
  --toc
  --toc-depth=3
  -o "$OUTPUT"
)

# Use custom template if it exists
if [ -f "$TEMPLATE" ]; then
  ARGS+=( --template="$TEMPLATE" )
fi

# Add bibliography and CSL if they exist
if [ -f "$BIB" ]; then
  ARGS+=( --bibliography="$BIB" )
fi
if [ -f "$CSL" ]; then
  ARGS+=( --csl="$CSL" )
fi

echo "Running pandoc to build $OUTPUT"
echo "Combining files: ${INPUT_FILES[*]}"
pandoc "${INPUT_FILES[@]}" "${ARGS[@]}"

echo "Built: $OUTPUT"
