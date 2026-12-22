#!/usr/bin/env bash
# Despliegue simulado. Uso: bash scripts/index.sh Apellido-Nombre
CARPETA="$1"
ERRORES=0

ok()    { echo "  [OK] $1"; }
falla() { echo "  [ERROR] $1"; ERRORES=$((ERRORES + 1)); }

echo "Comprobación 1: existencia de las 3 carpetas"
for d in controladores modelos servicios; do
  if [ -d "$CARPETA/$d" ]; then ok "$d"; else falla "falta $d"; fi
done

echo "Comprobación 2: existencia de los 6 archivos .md"
for f in controladores/principal.md controladores/secundario.md \
         modelos/usuario.md modelos/producto.md \
         servicios/autenticacion.md servicios/notificaciones.md; do
  if [ -f "$CARPETA/$f" ]; then ok "$f"; else falla "falta $f"; fi
done

echo "Comprobación 3: Bash y acceso al directorio"
if command -v bash >/dev/null 2>&1; then ok "Bash $BASH_VERSION"; else falla "Bash no disponible"; fi
if [ -n "$CARPETA" ] && [ -r "$CARPETA" ] && [ -x "$CARPETA" ]; then
  ok "acceso a $CARPETA"
else
  falla "sin acceso a la carpeta '$CARPETA'"
fi

if [ "$ERRORES" -eq 0 ]; then
  echo "RESULTADO FINAL: despliegue simulado EXITOSO"
else
  echo "RESULTADO FINAL: despliegue FALLIDO ($ERRORES errores)"
  exit 1
fi
