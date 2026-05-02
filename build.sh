#!/bin/bash
# build.sh — 一键编译论文
# 用法: ./build.sh [main|manual]  默认编译 main.tex
# 需要 XeLaTeX + biber 环境（TeX Live）

set -e

# 让 LaTeX 能找到 style/ 下的 .cls/.sty 和 figures/ 下的图片
export TEXINPUTS="./style//;./figures//;$TEXINPUTS"

MAIN="${1:-main}"

echo "=== 第 1 次 xelatex ==="
xelatex -interaction=nonstopmode "$MAIN"

echo "=== biber（参考文献）==="
biber "$MAIN"

echo "=== 第 2 次 xelatex ==="
xelatex -interaction=nonstopmode "$MAIN"

echo "=== 第 3 次 xelatex（完善交叉引用）==="
xelatex -interaction=nonstopmode "$MAIN"

echo ""
echo "=== 完成: ${MAIN}.pdf ==="
