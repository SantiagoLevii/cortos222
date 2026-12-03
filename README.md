# cortos222

Shortcuts de Hyprland de Levi, listos para instalar con un comando.
Soporta ambos formatos de config: `hyprland.conf` (hyprlang) y `hyprland.lua` (fork Lua).

## Instalacion

```bash
git clone https://github.com/SantiagoLevii/cortos222.git
cd cortos222
bash install.sh
```

El script:

1. Chequea que tengas Hyprland instalado.
2. **Detecta automaticamente** si usas `hyprland.conf` o `hyprland.lua`.
3. Hace backup timestamped de tu config actual.
4. Copia `cortos.conf` o `cortos.lua` a `~/.config/hypr/`.
5. Agrega la linea de carga (`source = ...` o `dofile(...)`) si no estaba.
6. **Valida la config antes de recargar.** Si queda rota, revierte sola.
7. Recarga Hyprland si hay sesion activa.
8. Avisa que dependencias te faltan.

Es idempotente: si corre dos veces, no duplica nada.

## Dependencias

```bash
sudo pacman -S --needed kitty rofi hyprlock grim slurp wl-clipboard wireplumber
```

Opcionales (apps lanzadas por shortcuts):

```bash
sudo pacman -S chromium discord steam
```

## Shortcuts principales

| Combo               | Accion                     |
|---------------------|----------------------------|
| Super+Return        | Abrir kitty                |
| Super+bar (`\|`)    | Rofi launcher              |
| Super+W             | Cerrar ventana             |
| Super+F             | Fullscreen                 |
| Super+ALT+M         | Maximizar                  |
| Super+T / Super+S   | Toggle floating            |
| Super+Flechas       | Mover foco                 |
| Super+SHIFT+Flechas | Swap de ventanas           |
| Super+1..0          | Ir a workspace             |
| Super+SHIFT+1..0    | Mover ventana a workspace  |
| Super+SHIFT+L       | Lock (hyprlock)            |
| Super+Print         | Screenshot a clipboard     |
| Super+ALT+Q         | Salir de Hyprland          |

Lista completa en `cortos.conf` / `cortos.lua`.

## Revertir

El script imprime el comando exacto al final:

```bash
cp ~/.config/hypr/<config>.bak-<fecha> ~/.config/hypr/<config>
rm ~/.config/hypr/cortos.<ext>
hyprctl reload
```
