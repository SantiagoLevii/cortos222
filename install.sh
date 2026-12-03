#!/usr/bin/env bash
# Instalador de los shortcuts de Hyprland de Levi para Cata.
# Uso: bash install.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/cortos.conf"
DST_DIR="$HOME/.config/hypr"
DST="$DST_DIR/cortos.conf"
HYPR_CONF="$DST_DIR/hyprland.conf"

echo ">> Instalador de shortcuts de Levi"

# 1. Chequeos basicos
if [[ ! -f "$SRC" ]]; then
    echo "ERROR: no encuentro $SRC" >&2
    exit 1
fi

if ! command -v hyprctl >/dev/null 2>&1; then
    echo "ERROR: Hyprland no esta instalado (no encuentro hyprctl)" >&2
    exit 1
fi

mkdir -p "$DST_DIR"

if [[ ! -f "$HYPR_CONF" ]]; then
    echo "ERROR: no existe $HYPR_CONF" >&2
    echo "Corre Hyprland al menos una vez primero." >&2
    exit 1
fi

# 2. Backup de la config actual
BACKUP="$HYPR_CONF.bak-$(date +%Y%m%d-%H%M%S)"
cp "$HYPR_CONF" "$BACKUP"
echo ">> Backup creado: $BACKUP"

# 3. Copiar el archivo de binds
cp "$SRC" "$DST"
echo ">> Copiado $DST"

# 4. Agregar source si no esta ya
SOURCE_LINE="source = ~/.config/hypr/cortos.conf"
if grep -Fxq "$SOURCE_LINE" "$HYPR_CONF"; then
    echo ">> hyprland.conf ya tenia el source, no toco nada"
else
    printf '\n# Shortcuts de Levi\n%s\n' "$SOURCE_LINE" >> "$HYPR_CONF"
    echo ">> Agregado 'source' a hyprland.conf"
fi

# 5. Recargar Hyprland si hay sesion activa
if [[ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]]; then
    hyprctl reload
    echo ">> Hyprland recargado"
else
    echo ">> No hay sesion de Hyprland activa. Reinicia o entra a Hyprland para aplicar."
fi

# 6. Sugerir dependencias faltantes
echo ""
echo ">> Chequeando dependencias opcionales:"
MISSING=()
for cmd in kitty rofi hyprlock grim slurp wl-copy wpctl; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        MISSING+=("$cmd")
    fi
done

if ((${#MISSING[@]})); then
    echo "   Faltan: ${MISSING[*]}"
    echo "   Instalar con:"
    echo "     sudo pacman -S --needed kitty rofi hyprlock grim slurp wl-clipboard wireplumber"
else
    echo "   Todo OK."
fi

echo ""
echo ">> Listo. Para revertir:"
echo "   cp $BACKUP $HYPR_CONF && rm $DST && hyprctl reload"
