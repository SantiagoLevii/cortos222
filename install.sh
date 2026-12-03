#!/usr/bin/env bash
# Instalador de los shortcuts de Hyprland de Levi.
# Detecta automaticamente si tu config es hyprland.conf (hyprlang) o hyprland.lua (fork Lua)
# e instala la version correcta.
#
# Uso: bash install.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_CONF="$SCRIPT_DIR/cortos.conf"
SRC_LUA="$SCRIPT_DIR/cortos.lua"
DST_DIR="$HOME/.config/hypr"
HYPR_CONF="$DST_DIR/hyprland.conf"
HYPR_LUA="$DST_DIR/hyprland.lua"

echo ">> Instalador de shortcuts de Levi"

# 1. Chequeo basico de Hyprland
if ! command -v hyprctl >/dev/null 2>&1; then
    echo "ERROR: Hyprland no esta instalado (no encuentro hyprctl)" >&2
    exit 1
fi

mkdir -p "$DST_DIR"

# 2. Detectar formato de config
MODE=""
if [[ -f "$HYPR_LUA" ]]; then
    MODE="lua"
elif [[ -f "$HYPR_CONF" ]]; then
    MODE="conf"
else
    echo "ERROR: no existe ni $HYPR_CONF ni $HYPR_LUA" >&2
    echo "Corre Hyprland al menos una vez primero." >&2
    exit 1
fi

# Si existen los dos, preguntar cual usar (hyprland-lua fork prefiere .lua)
if [[ -f "$HYPR_LUA" && -f "$HYPR_CONF" ]]; then
    echo ">> Encontre ambos: hyprland.lua y hyprland.conf"
    echo "   Usando hyprland.lua (el fork Lua le da prioridad)."
    MODE="lua"
fi

echo ">> Formato detectado: $MODE"

# 3. Instalacion segun formato
if [[ "$MODE" == "lua" ]]; then
    if [[ ! -f "$SRC_LUA" ]]; then
        echo "ERROR: no encuentro $SRC_LUA" >&2
        exit 1
    fi

    TARGET="$DST_DIR/cortos.lua"
    BACKUP="$HYPR_LUA.bak-$(date +%Y%m%d-%H%M%S)"
    cp "$HYPR_LUA" "$BACKUP"
    echo ">> Backup: $BACKUP"

    cp "$SRC_LUA" "$TARGET"
    echo ">> Copiado: $TARGET"

    LOAD_LINE='dofile(os.getenv("HOME") .. "/.config/hypr/cortos.lua")'
    if grep -Fq "$LOAD_LINE" "$HYPR_LUA"; then
        echo ">> hyprland.lua ya lo cargaba, no toco nada"
    else
        printf '\n-- Shortcuts de Levi\n%s\n' "$LOAD_LINE" >> "$HYPR_LUA"
        echo ">> Agregado dofile() a hyprland.lua"
    fi
else
    if [[ ! -f "$SRC_CONF" ]]; then
        echo "ERROR: no encuentro $SRC_CONF" >&2
        exit 1
    fi

    TARGET="$DST_DIR/cortos.conf"
    BACKUP="$HYPR_CONF.bak-$(date +%Y%m%d-%H%M%S)"
    cp "$HYPR_CONF" "$BACKUP"
    echo ">> Backup: $BACKUP"

    cp "$SRC_CONF" "$TARGET"
    echo ">> Copiado: $TARGET"

    SOURCE_LINE="source = ~/.config/hypr/cortos.conf"
    if grep -Fxq "$SOURCE_LINE" "$HYPR_CONF"; then
        echo ">> hyprland.conf ya tenia el source, no toco nada"
    else
        printf '\n# Shortcuts de Levi\n%s\n' "$SOURCE_LINE" >> "$HYPR_CONF"
        echo ">> Agregado source a hyprland.conf"
    fi
fi

# 4. Validar la config antes de recargar (asi no rompemos la sesion)
echo ">> Validando config..."
VERIFY_FILE="$([[ "$MODE" == "lua" ]] && echo "$HYPR_LUA" || echo "$HYPR_CONF")"
if ! Hyprland --verify-config -c "$VERIFY_FILE" >/tmp/cortos222-verify.log 2>&1; then
    echo "ERROR: la config quedo rota. Revirtiendo..." >&2
    cp "$BACKUP" "$VERIFY_FILE"
    rm -f "$TARGET"
    echo "   Backup restaurado desde $BACKUP" >&2
    echo "   Log: /tmp/cortos222-verify.log" >&2
    exit 1
fi
echo ">> Config valida."

# 5. Recargar si hay sesion activa
if [[ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]]; then
    hyprctl reload
    echo ">> Hyprland recargado"
else
    echo ">> No hay sesion de Hyprland activa. Reinicia para aplicar."
fi

# 6. Dependencias opcionales
echo ""
echo ">> Chequeando dependencias:"
MISSING=()
for cmd in kitty rofi hyprlock grim slurp wl-copy wpctl; do
    command -v "$cmd" >/dev/null 2>&1 || MISSING+=("$cmd")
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
echo "   cp $BACKUP $VERIFY_FILE && rm $TARGET && hyprctl reload"
