# cortos222

Shortcuts de Hyprland de Levi, empaquetados para instalar con un comando.

## Instalacion

```bash
git clone https://github.com/<usuario>/cortos222.git
cd cortos222
bash install.sh
```

El script:

1. Chequea que tengas Hyprland instalado.
2. Hace backup de tu `~/.config/hypr/hyprland.conf` actual.
3. Copia `cortos.conf` a `~/.config/hypr/cortos.conf`.
4. Agrega `source = ~/.config/hypr/cortos.conf` al final de tu `hyprland.conf` (solo si no estaba).
5. Recarga Hyprland si hay sesion activa.
6. Avisa que dependencias opcionales te faltan.

## Dependencias

Minimas para que todos los binds funcionen:

```bash
sudo pacman -S --needed kitty rofi hyprlock grim slurp wl-clipboard wireplumber
```

Opcionales (apps lanzadas por shortcuts):

```bash
sudo pacman -S chromium discord steam
```

## Shortcuts principales

| Combo              | Accion                        |
|--------------------|-------------------------------|
| Super+Return       | Abrir kitty                   |
| Super+bar (`|`)    | Rofi launcher                 |
| Super+W            | Cerrar ventana                |
| Super+F            | Fullscreen                    |
| Super+ALT+M        | Maximizar                     |
| Super+T / Super+S  | Toggle floating               |
| Super+Flechas      | Mover foco                    |
| Super+SHIFT+Flechas| Swap de ventanas              |
| Super+1..0         | Ir a workspace                |
| Super+SHIFT+1..0   | Mover ventana a workspace     |
| Super+SHIFT+L      | Lock (hyprlock)               |
| Super+Print        | Screenshot a clipboard        |
| Super+ALT+Q        | Salir de Hyprland             |

Lista completa: ver `cortos.conf`.

## Revertir

El script imprime el comando exacto al final. Basicamente:

```bash
cp ~/.config/hypr/hyprland.conf.bak-<fecha> ~/.config/hypr/hyprland.conf
rm ~/.config/hypr/cortos.conf
hyprctl reload
```
