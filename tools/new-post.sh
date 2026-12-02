#!/usr/bin/env bash
# Usage: tools/new-post.sh "Post title" [--draft]
set -euo pipefail
title="${1:?title required}"
slug=$(echo "$title" | iconv -t ascii//TRANSLIT | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g;s/^-|-$//g')
if [[ "${2:-}" == "--draft" ]]; then f="_drafts/$slug.md"; else f="_posts/$(date +%F)-$slug.md"; fi
printf -- '---\ntitle: "%s"\nsubtitle: ""\n# image: /assets/img/file.jpg\n# caption: ""\n---\n\n' "$title" > "$f"
echo "$f"
