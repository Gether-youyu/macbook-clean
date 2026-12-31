#!/bin/bash
# MacBook clean - 只读扫描。不删除、不修改任何文件。
# 用法: bash ./scripts/scan.sh
set -u

echo "=== 磁盘真实用量 ==="
df -h /System/Volumes/Data 2>/dev/null | tail -1

echo
echo "=== 顶层目录（可见）==="
du -sh "$HOME"/*/ 2>/dev/null | sort -h | tail -20

echo
echo "=== 隐藏目录 ==="
du -sh "$HOME"/.[!.]*/ 2>/dev/null | sort -h | tail -25

echo
echo "=== Library 构成 ==="
du -sh "$HOME/Library/Caches" "$HOME/Library/Logs" "$HOME/Library/Containers" "$HOME/Library/Application Support" 2>/dev/null

echo "-- Caches 前 12 --"
du -sh "$HOME/Library/Caches"/*/ 2>/dev/null | sort -h | tail -12

echo "-- Application Support 前 12 --"
du -sh "$HOME/Library/Application Support"/*/ 2>/dev/null | sort -h | tail -12

echo
echo "=== 系统临时目录 ==="
du -sh /private/var/folders/*/*/T 2>/dev/null | tail -3

echo
echo "=== 其他缓存 ==="
du -sh "$HOME/.npm" "$HOME/.cache" 2>/dev/null

echo
echo "=== 废纸篓 ==="
du -sh "$HOME/.Trash" 2>/dev/null

echo
echo "=== 大文件 (>200M，排除 Caches/.git/node_modules) ==="
find "$HOME" -type f -size +200M \
  -not -path '*/Library/Caches/*' \
  -not -path '*/.git/*' \
  -not -path '*/node_modules/*' 2>/dev/null | head -30 | while read -r f; do
    ls -lh "$f" 2>/dev/null | awk '{print $5, $9, $6, $7, $8}'
  done
