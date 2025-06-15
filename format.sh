#!/bin/sh

# エラーが発生したら即座に終了
set -e

# Xcodeのswift-formatを使用
SWIFT_FORMAT="$(xcrun --find swift-format)"

# プロジェクトのSwiftファイルをフォーマット
find "${SRCROOT}" -name "*.swift" -not -path "*/\.*" -not -path "*/Pods/*" -not -path "*/Carthage/*" | while read file; do
    echo "Formatting $file"
    "${SWIFT_FORMAT}" format --in-place --configuration "${SRCROOT}/.swift-format" "$file"
done
