#!/bin/bash
set -euo pipefail

project_root="$(cd "$(dirname "$0")" && pwd)"
build_root="$(mktemp -d "${TMPDIR:-/tmp}/markdown-open-router.XXXXXX")"
app_bundle="$build_root/Markdown Open Router.app"

mkdir -p "$app_bundle/Contents/MacOS"

swiftc -parse-as-library \
  "$project_root/Sources/MarkdownOpenRouter.swift" \
  -o "$app_bundle/Contents/MacOS/MarkdownOpenRouter"

cp "$project_root/Resources/Info.plist" \
  "$app_bundle/Contents/Info.plist"

xattr -cr "$app_bundle"

codesign --force --deep --sign - "$app_bundle"
codesign --verify --deep --strict "$app_bundle"

echo "Built and verified: $app_bundle"
