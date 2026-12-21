#!/bin/bash

# Використання: count_files.sh [-d директорія] [-e розширення] [-r] [-s] [-v] [-h]

TARGET_DIR="/etc"
EXT=""
RECURSIVE=0
SHOW_SIZE=0
VERSION="2.0"

# Конфіг 
CONF_FILE="/etc/count_files.conf"
[ -r "$CONF_FILE" ] && . "$CONF_FILE"

usage() {
    echo "count_files.sh версія $VERSION"
    echo "Використання: $0 [-d директорія] [-e розширення] [-r] [-s] [-v] [-h]"
    echo "  -d  директорія (за замовчуванням /etc)"
    echo "  -e  розширення, наприклад conf"
    echo "  -r  рекурсивно, з усіма піддиректоріями"
    echo "  -s  показати загальний розмір"
    echo "  -v  показати версію"
    echo "  -h  довідка"
}

while getopts "d:e:rsvh" opt; do
    case $opt in
        d) TARGET_DIR="$OPTARG" ;;
        e) EXT="$OPTARG" ;;
        r) RECURSIVE=1 ;;
        s) SHOW_SIZE=1 ;;
        v) echo "count_files $VERSION"; exit 0 ;;
        h) usage; exit 0 ;;
        *) usage; exit 1 ;;
    esac
done

if [ ! -d "$TARGET_DIR" ]; then
    echo "Помилка: директорія $TARGET_DIR не існує"
    exit 1
fi

FIND_ARGS=("$TARGET_DIR")
[ "$RECURSIVE" -eq 0 ] && FIND_ARGS+=(-maxdepth 1)
FIND_ARGS+=(-type f)
[ -n "$EXT" ] && FIND_ARGS+=(-name "*.$EXT")

file_count=$(find "${FIND_ARGS[@]}" 2>/dev/null | wc -l)

echo "======================================"
echo "Директорія: $TARGET_DIR"
[ -n "$EXT" ] && echo "Фільтр: *.$EXT"
[ "$RECURSIVE" -eq 1 ] && echo "Режим: рекурсивний"
echo "======================================"
echo "Кількість звичайних файлів: $file_count"

if [ "$SHOW_SIZE" -eq 1 ]; then
    total=$(find "${FIND_ARGS[@]}" -print0 2>/dev/null | du -cb --files0-from=- 2>/dev/null | tail -n 1 | cut -f1)
    echo "Загальний розмір: ${total:-0} байт"
fi

exit 0
