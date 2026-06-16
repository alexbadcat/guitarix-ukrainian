#!/bin/sh
# 🇺🇦 Українська локалізація Guitarix — деінсталятор
# https://github.com/alexbadcat/guitarix-ukrainian
set -e

MO_DEST="/usr/share/locale/uk/LC_MESSAGES/guitarix.mo"

echo "🇺🇦 Видалення української локалізації Guitarix..."

if [ "$(id -u)" = "0" ]; then SUDO=""; else SUDO="sudo"; fi

if [ -f "$MO_DEST" ]; then
    $SUDO rm -f "$MO_DEST"
    echo "✅ Видалено: $MO_DEST"
else
    echo "  • нічого видаляти — $MO_DEST не знайдено"
fi

echo
echo "Готово. Guitarix знову запускатиметься мовою системи."
