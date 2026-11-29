#!/bin/bash
set -e
cd "$(dirname "$0")"

for page in index publications research teaching outreach news; do
    section="$page"
    if [ "$page" = index ]; then
        section=home
    fi
    pandoc "$page.md" --standalone --template=_includes/site.html --css=style_md.css \
        --variable="$section" -o "$page.html"
done
