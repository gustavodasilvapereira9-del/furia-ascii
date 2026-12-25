
#!/usr/bin/env bash
set -euo pipefail

BIN_DIR="$HOME/.local/bin"
URL="https://raw.githubusercontent.com/gustavodasilvapereira9-del/furia-ascii/main/furia.py"

command -v python3 >/dev/null || {
    echo "Erro: Python 3 não encontrado."
    exit 1
}

mkdir -p "$BIN_DIR"

python3 - "$URL" "$BIN_DIR/furia" <<'PY'
import sys
import urllib.request

url, destination = sys.argv[1], sys.argv[2]

request = urllib.request.Request(
    url, headers={"User-Agent": "FURIA-ASCII-Installer"}
)

with urllib.request.urlopen(request, timeout=20) as response:
    content = response.read()

if not content.startswith(b"#!/usr/bin/env python3"):
    raise SystemExit("Erro: arquivo furia.py inválido.")

with open(destination, "wb") as file:
    file.write(content)
PY

chmod +x "$BIN_DIR/furia"

echo "FURIA ASCII instalado!"
echo "Execute: $BIN_DIR/furia"

