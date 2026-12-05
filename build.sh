#!/usr/bin/env bash
# 编译论文：两遍 xelatex，第二遍解析交叉引用与总页数
set -euo pipefail
cd "$(dirname "$0")/paper"

if [[ "${1:-}" == "--clean" ]]; then
  rm -f ./*.aux ./*.log ./*.out ./*.abs ./*.synctex.gz
fi

for pass in 1 2; do
  echo "xelatex pass ${pass} ..."
  xelatex -interaction=nonstopmode -include-directory=cn-stubs manuscript.tex > /dev/null
done
echo "完成：paper/manuscript.pdf"
