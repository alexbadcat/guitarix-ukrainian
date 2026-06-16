#!/bin/sh
# 🇺🇦 Українська локалізація Guitarix — інсталятор
# https://github.com/alexbadcat/guitarix-ukrainian
set -e

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)
MO_DEST="/usr/share/locale/uk/LC_MESSAGES/guitarix.mo"
SRC_PO="$SCRIPT_DIR/po/uk.po"
SRC_MO="$SCRIPT_DIR/guitarix.mo"

echo "🇺🇦 Встановлення української локалізації Guitarix..."

# sudo-обгортка (якщо вже root — без sudo)
if [ "$(id -u)" = "0" ]; then SUDO=""; else SUDO="sudo"; fi

# Готуємо .mo: якщо є msgfmt — компілюємо свіже з uk.po, інакше беремо готове
TMP=""
if command -v msgfmt >/dev/null 2>&1; then
    echo "  • компілюю po/uk.po → .mo (msgfmt)"
    TMP=$(mktemp)
    msgfmt -o "$TMP" "$SRC_PO"
    SRC="$TMP"
else
    echo "  • msgfmt не знайдено — ставлю готовий guitarix.mo"
    SRC="$SRC_MO"
fi

$SUDO install -D -m 644 "$SRC" "$MO_DEST"
[ -n "$TMP" ] && rm -f "$TMP"

echo "✅ Встановлено: $MO_DEST"
echo
echo "▶ Як запустити українською:"
echo "   • якщо системна локаль уже українська (uk_UA) — Guitarix буде UA автоматично;"
echo "   • інакше запускай так:  LANG=uk_UA.UTF-8 guitarix"
echo
echo "   Якщо локалі uk_UA немає — згенеруй її один раз:"
echo "     sudo locale-gen uk_UA.UTF-8 && sudo update-locale"
echo
echo "Слава Україні! 🇺🇦🎸"
