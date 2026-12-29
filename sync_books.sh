#!/usr/bin/env bash
# Copy the built books pages from the crisis-and-opportunity-books repo into docs/books/.
# Usage: ./sync_books.sh path/to/crisis-and-opportunity-books
# Run hourly by .github/workflows/sync-books.yml; safe to rerun by hand.
# Files that exist only here (shadow.html, shadow.epub, style.css) are left alone.
set -euo pipefail

src="${1:?usage: $0 path/to/crisis-and-opportunity-books}/docs"
dest="$(cd "$(dirname "$0")" && pwd)/docs/books"

test -f "$src/index.html"
for f in "$src"/*; do
  name="$(basename "$f")"
  case "$name" in
    # The books repo writes this site's address with http://; this site uses https://.
    *.html|*.xml|*.txt) sed 's#http://crisisopportunity\.org#https://crisisopportunity.org#g' "$f" > "$dest/$name" ;;
    *) cp -R "$f" "$dest/" ;;
  esac
done
