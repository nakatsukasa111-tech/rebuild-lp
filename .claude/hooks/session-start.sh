#!/usr/bin/env bash
# Claude Code を開いたときに自動で動く仕掛け（開発ルール.md 7章）
# 1) GitHubの最新を取り込む  2) まだ点検していない [mobile] の記録を知らせる

# クラウド（iPhone）で開いたときは何もしない
[ "$CLAUDE_CODE_REMOTE" = "true" ] && exit 0

cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0

msgs=""

# 1) GitHubの最新を取り込む
if git remote get-url origin >/dev/null 2>&1; then
  if ! git fetch --all --prune --quiet 2>/dev/null; then
    msgs="${msgs}【自動のお知らせ】GitHubから最新を受け取れませんでした（ネット接続やGitHubへのログインを確認）。作業に入る前に、そのことを中務さんに伝えてください。\n"
  elif git rev-parse --abbrev-ref '@{u}' >/dev/null 2>&1; then
    if [ -n "$(git status --porcelain --untracked-files=no 2>/dev/null)" ]; then
      msgs="${msgs}【自動のお知らせ】まだ記録（commit）していない変更があるため、GitHubの最新の自動取り込み（pull）を止めました。作業に入る前に、その変更の扱いを中務さんに確認してください。\n"
    elif ! git merge --ff-only --quiet '@{u}' >/dev/null 2>&1; then
      msgs="${msgs}【自動のお知らせ】GitHubの最新を自動で取り込めませんでした（パソコン側とGitHub側の両方に別々の変更があります）。作業に入る前に、状況を中務さんに分かる言葉で説明し、どうそろえるか相談してください。\n"
    fi
  fi
fi

# 2) まだ点検していない [mobile] の記録を探す
checked=".claude/checked-mobile.txt"
pending=""
while IFS='|' read -r full short date subject; do
  [ -z "$full" ] && continue
  if [ -f "$checked" ] && grep -qx "$full" "$checked" 2>/dev/null; then
    continue
  fi
  pending="${pending}- ${short}（${date}）${subject}　ID: ${full}\n"
done <<EOT
$(git log --all -F --grep='[mobile]' --format='%H|%h|%ad|%s' --date=short -n 30 2>/dev/null)
EOT

if [ -n "$pending" ]; then
  msgs="${msgs}【外出先の変更が未点検です】作業に入る前に、次の記録の変更内容を確認し（git show）、NeeDSの共通ルール（開発ルール.md・このリポジトリのCLAUDE.md）に照らして点検し、結果を中務さんに報告してください。main以外の枝にある場合は、その枝の名前も伝えてください。点検が終わったら、点検した記録のID（40桁）を ${checked} に1行ずつ書き足してください（このファイルはGitHubに送りません）。\n${pending}"
fi

[ -n "$msgs" ] && printf '%b' "$msgs"
exit 0
