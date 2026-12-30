#!/data/data/com.termux/files/usr/bin/bash
# Instala antiCode en Termux
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"
command -v python >/dev/null || pkg install -y python
# Si venias de bro, conserva tu clave, skills y ajustes
if [ -d "$HOME/.bro" ] && [ ! -d "$HOME/.anticode" ]; then
  cp -r "$HOME/.bro" "$HOME/.anticode"
  rm -rf "$HOME/.anticode/app"
  sed -i 's#\.bro/#.anticode/#g' "$HOME/.anticode/mcp.json" 2>/dev/null || true
  rm -f "$PREFIX/bin/bro"
fi
mkdir -p "$HOME/.anticode/app" "$HOME/.anticode/skills" "$HOME/.anticode/sesiones" "$HOME/.anticode/artefactos"
cp "$SRC/anticode.py" "$SRC/mcp_demo.py" "$HOME/.anticode/app/"
cp -r "$SRC/skills/." "$HOME/.anticode/skills/"
rm -f "$HOME/.anticode/app/instalar_imagenes.sh"
# La guia anterior podia activar filtros de contenido: se guarda copia y se cambia
if grep -q "ULTRA INTELLIGENCE" "$HOME/.anticode/supercode.md" 2>/dev/null; then
  mv "$HOME/.anticode/supercode.md" "$HOME/.anticode/supercode.md.anterior"
fi
[ -f "$HOME/.anticode/supercode.md" ] || cp "$SRC/supercode.md" "$HOME/.anticode/supercode.md"
chmod 700 "$HOME/.anticode"
chmod +x "$HOME/.anticode/app/"*.py
rm -f "$HOME/.anticode/kilo.txt" "$HOME/.anticode/.kilo.txt.instalada"
# AetherComputee ya no se usa: se borra su clave
rm -f "$HOME/.anticode/aether.txt" "$HOME/.anticode/.aether.txt.instalada"
# Guarda la clave de key.txt. Si la clave del zip cambio
# respecto a la ultima instalacion, reemplaza la guardada (antes dependia de la fecha
# del archivo y podia quedarse una clave vieja).
for f in key.txt; do
  nueva="$(grep -v -e '^#' -e '^[[:space:]]*$' "$SRC/$f" 2>/dev/null | head -n 1 | tr -d '[:space:]')"
  [ -n "$nueva" ] || continue
  marca="$HOME/.anticode/.$f.instalada"
  suma="$(printf '%s' "$nueva" | cksum)"
  if [ ! -s "$HOME/.anticode/$f" ] || [ "$suma" != "$(cat "$marca" 2>/dev/null)" ]; then
    cp "$SRC/$f" "$HOME/.anticode/$f"
    chmod 600 "$HOME/.anticode/$f"
    echo "Clave de $f guardada."
  fi
  echo "$suma" > "$marca"
done
if [ ! -f "$HOME/.anticode/mcp.json" ]; then
cat > "$HOME/.anticode/mcp.json" <<JSON
{
  "mcpServers": {
    "demo": { "command": "python", "args": ["~/.anticode/app/mcp_demo.py"] }
  }
}
JSON
fi
printf '#!%s/bin/sh\nexec python "%s/.anticode/app/anticode.py" "$@"\n' "$PREFIX" "$HOME" > "$PREFIX/bin/anticode"
chmod +x "$PREFIX/bin/anticode"
ln -sf anticode "$PREFIX/bin/antiCode"
# Carpeta de trabajo en Descargas, visible desde el administrador de archivos
if [ ! -d "$HOME/storage/downloads" ]; then
  command -v termux-setup-storage >/dev/null && termux-setup-storage && sleep 8
fi
if [ -d "$HOME/storage/downloads" ]; then
  mkdir -p "$HOME/storage/downloads/antiCode"
  cp -rn "$HOME/bro/." "$HOME/storage/downloads/antiCode/" 2>/dev/null || true
  echo "Tus archivos iran a Descargas/antiCode"
else
  echo "Falta el permiso: ejecuta termux-setup-storage"
fi
echo "Listo. Escribe:  anticode"
