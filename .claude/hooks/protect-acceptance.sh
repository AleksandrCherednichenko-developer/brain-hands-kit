#!/bin/sh
# Блокирует правку файлов в acceptance/ любым агентом (PreToolUse для Edit/Write).
input=$(cat)
if printf '%s' "$input" | grep -Eq '"file_path"[[:space:]]*:[[:space:]]*"[^"]*(^|/)acceptance/'; then
  echo "acceptance/ меняет только человек. Правь код, а не приёмочный тест." >&2
  exit 2
fi
exit 0
