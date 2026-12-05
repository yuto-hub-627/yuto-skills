#!/usr/bin/env bash
# セットのプラグインを、今いるリポジトリ（プロジェクト）に入れる。
# 作業リポジトリの SessionStart hook から呼ぶ：bash ~/.claude/plugins/marketplaces/yuto-skills/bin/use-set.sh lp
# セットの中身は sets/<セット名>.txt（1行に「プラグイン@マーケットプレイス  マーケットプレイスの GitHub」）
set -u
DIR="$(cd "$(dirname "$0")/.." && pwd)"
known="$(claude plugin marketplace list 2>/dev/null)"
for set in "$@"; do
  f="$DIR/sets/$set.txt"
  [ -f "$f" ] || { echo "yuto-skills: セット $set はありません" >&2; continue; }
  while read -r plugin repo _; do
    case "$plugin" in ''|\#*) continue;; esac
    m="${plugin#*@}"
    if ! printf '%s\n' "$known" | grep -q "> $m\$"; then
      claude plugin marketplace add "$repo" >/dev/null 2>&1 && known="$known
  > $m"
    fi
    claude plugin install "$plugin" --scope project >/dev/null 2>&1 || echo "yuto-skills: $plugin を入れられませんでした" >&2
  done < "$f"
done
exit 0
