#!/usr/bin/env bash
# verificar.sh: controles de la CI «Verificar» de este repositorio de documentación (ENTREGA.md §4).
#   1. sintaxis de los scripts de shell versionados;
#   2. enlaces relativos de los Markdown; en PROMPTs/, que los agentes no editan, un enlace roto es aviso;
#   3. ningún secreto con forma conocida versionado.
set -uo pipefail
cd "$(dirname "$0")/.."
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { echo "FALLA: no es un repositorio git"; exit 1; }
fallas=0
falla() { echo "FALLA: $*"; fallas=$((fallas + 1)); }

# Sintaxis de shell: los *.sh y los archivos que empiezan con un shebang de bash o sh.
while IFS= read -r -d '' f; do
  case "$f" in
    *.sh) ;;
    *) head -n 1 -- "$f" 2>/dev/null | grep -qaE '^#!.*\b(bash|sh)\b' || continue ;;
  esac
  bash -n -- "$f" || falla "sintaxis de $f"
done < <(git ls-files -z)

AVISO_ENLACES=(PROMPTs/)
# Enlaces relativos de los Markdown: el destino existe dentro del repositorio. Se leen los enlaces en
# línea (con o sin <...> y título) y las definiciones de referencia; se saltean los bloques de código
# (``` o ~~~) y el código en línea. Los argumentos son prefijos que sólo dan AVISO.
python3 -I - "${AVISO_ENLACES[@]}" <<'PY' || fallas=$((fallas + 1))
import os, re, subprocess, sys
from urllib.parse import unquote

aviso = tuple(sys.argv[1:])
raiz = os.path.realpath('.')
FENCE = re.compile(r'^ {0,3}(`{3,}|~{3,})')
INLINE = re.compile(r'\]\(\s*(<[^>\n]*>|[^)\s]+)(?:\s+(?:"[^"]*"|\'[^\']*\'|\([^)]*\)))?\s*\)')
REFDEF = re.compile(r'^ {0,3}\[[^\]]+\]:\s*(<[^>]*>|\S+)')
ESQUEMA = re.compile(r'^[A-Za-z][A-Za-z0-9+.-]*:')
malos = 0
salida = subprocess.run(['git', 'ls-files', '-z', '*.md'], capture_output=True, text=True, check=True).stdout
for f in filter(None, salida.split('\0')):
    abierta = None
    for n, linea in enumerate(open(f, encoding='utf-8'), 1):
        m = FENCE.match(linea)
        if abierta is None and m:
            abierta = m.group(1)
            continue
        if abierta is not None:
            if m and m.group(1)[0] == abierta[0] and len(m.group(1)) >= len(abierta) and not linea.strip(' \n`~'):
                abierta = None
            continue
        linea = re.sub(r'(`+)(?!`).*?(?<!`)\1(?!`)', '', linea)
        for destino in INLINE.findall(linea) + REFDEF.findall(linea):
            destino = unquote(destino.strip('<>').split('#')[0])
            if not destino or ESQUEMA.match(destino):
                continue
            base = raiz if destino.startswith('/') else os.path.join(raiz, os.path.dirname(f))
            ruta = os.path.realpath(os.path.join(base, destino.lstrip('/')))
            if (ruta == raiz or ruta.startswith(raiz + os.sep)) and os.path.exists(ruta):
                continue
            if aviso and f.startswith(aviso):
                print(f'AVISO: enlace roto en un archivo que los agentes no editan: {f}:{n} -> {destino}')
            else:
                print(f'FALLA: enlace roto {f}:{n} -> {destino}')
                malos += 1
sys.exit(1 if malos else 0)
PY

# Secretos con forma conocida: tokens de GitHub (ghp_, gho_, ghu_, ghs_, ghr_, github_pat_),
# claves de Anthropic (sk-ant-) y claves privadas PEM. El patrón no coincide consigo mismo.
patron='(gh[pousr]_[A-Za-z0-9]{36}|github_pat_[A-Za-z0-9_]{22,}|sk-ant-[A-Za-z0-9_-]{20,}|-----BEGIN [A-Z ]*PRIVATE KEY-----)'
git grep -qE "$patron" -- .
case $? in
  0) falla "posible secreto versionado: ubicalo con git grep -nE y el patrón de este script" ;;
  1) ;;
  *) falla "git grep no pudo buscar secretos" ;;
esac

[ "$fallas" -eq 0 ] && echo "OK: verificación completa" || { echo "$fallas falla(s)"; exit 1; }
