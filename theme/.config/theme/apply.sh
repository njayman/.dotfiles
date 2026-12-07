#!/bin/sh
# One place for the desktop look, run by sway and i3.
# gsettings covers sway/Wayland GTK; xfconf covers XFCE and i3+XFCE (xfsettingsd).
GTK=Rainbowmetal-Dark
WM=Colloid-Dark # xfwm4 title bars (plain XFCE only); rainbowmetal has none
ICONS=Colloid-Red-Dark
CURSOR=oreo_black_cursors
CURSOR_SIZE=24
FONT="Fira Sans 11"
MONO="JetBrainsMono Nerd Font 11"

if command -v gsettings >/dev/null; then
  s() { gsettings set org.gnome.desktop.interface "$@"; }
  s gtk-theme "$GTK"; s icon-theme "$ICONS"
  s cursor-theme "$CURSOR"; s cursor-size "$CURSOR_SIZE"
  s font-name "$FONT"; s document-font-name "$FONT"; s monospace-font-name "$MONO"
  s color-scheme prefer-dark
fi

if command -v xfconf-query >/dev/null; then
  x() { xfconf-query -c "$1" -p "$2" -n -t "$3" -s "$4"; }
  x xsettings /Net/ThemeName string "$GTK"
  x xsettings /Net/IconThemeName string "$ICONS"
  x xsettings /Gtk/CursorThemeName string "$CURSOR"
  x xsettings /Gtk/CursorThemeSize int "$CURSOR_SIZE"
  x xsettings /Gtk/FontName string "$FONT"
  x xsettings /Gtk/MonospaceFontName string "$MONO"
  x xfwm4 /general/theme string "$WM"
  x xfwm4 /general/title_font string "Fira Sans Bold 10"
fi

# libadwaita (GTK4) apps ignore gtk-theme: point ~/.config/gtk-4.0 at the theme's css.
for d in "$HOME/.themes" "$HOME/.local/share/themes" /usr/share/themes; do
  [ -d "$d/$GTK/gtk-4.0" ] || continue
  for f in gtk.css gtk-dark.css assets; do
    [ -e "$d/$GTK/gtk-4.0/$f" ] && ln -sfn "$d/$GTK/gtk-4.0/$f" "$HOME/.config/gtk-4.0/$f"
  done
  break
done
