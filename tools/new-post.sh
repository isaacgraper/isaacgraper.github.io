#!/usr/bin/env bash
# Usage: tools/new-post.sh "Post title" [--draft]
set -euo pipefail
title="${1:?title required}"
slug=$(echo "$title" | iconv -t ascii//TRANSLIT | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g;s/^-|-$//g')
f="_posts/$(date +%F)-$slug.md"
pub=""; [[ "${2:-}" == "--draft" ]] && pub="published: false\n"
printf -- "---\n${pub}title: \"%s\"\nsubtitle: \"\"\n# image: /assets/img/file.jpg\n# caption: \"\"\n---\n\n" "$title" > "$f"
echo "$f"
