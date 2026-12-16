#!/usr/bin/env bash
# verificar.sh: controles de la CI «Verificar» de este repositorio de documentación.
#   1. sintaxis de los scripts de bash versionados;
#   2. enlaces relativos de los Markdown versionados: el destino existe (fuera de bloques de código);
#   3. ningún token con forma conocida versionado.
set -uo pipefail
cd "$(dirname "$0")/.."
fallas=0
falla() { echo "FALLA: $*"; fallas=$((fallas + 1)); }

while IFS= read -r -d '' f; do bash -n "$f" || falla "sintaxis de $f"; done < <(git ls-files -z '*.sh')

python3 -I - <<'PY' || fallas=$((fallas + 1))
import os, re, subprocess, sys
malos = []
archivos = subprocess.run(['git', 'ls-files', '-z', '*.md'], capture_output=True, text=True).stdout.split('\0')
for f in filter(None, archivos):
    texto = re.sub(r'```.*?```', '', open(f, encoding='utf-8').read(), flags=re.S)
    for destino in re.findall(r'\]\(([^)\s]+)\)', texto):
        if re.match(r'^(https?:|mailto:|#)', destino):
            continue
        ruta = os.path.normpath(os.path.join(os.path.dirname(f), destino.split('#')[0]))
        if not os.path.exists(ruta):
            malos.append(f'{f} -> {destino}')
for m in malos:
    print('FALLA: enlace roto', m)
sys.exit(1 if malos else 0)
PY

if git grep -nE '(ghp_|github_pat_|gho_|sk-ant-)[A-Za-z0-9_]{10,}' -- . ':!Herramientas/verificar.sh' >/dev/null; then
  falla "posible token versionado"
fi

[ "$fallas" -eq 0 ] && echo "OK: verificación completa" || { echo "$fallas falla(s)"; exit 1; }
