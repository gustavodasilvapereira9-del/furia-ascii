#!/usr/bin/env bash
set -euo pipefail

BIN_DIR="${HOME}/.local/bin"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

if ! command -v python3 >/dev/null 2>&1; then
    echo "Erro: Python 3 não foi encontrado."
    echo "Instale Python 3 e execute este instalador novamente."
    exit 1
fi

mkdir -p "$BIN_DIR"
install -m 755 "$SCRIPT_DIR/furia.py" "$BIN_DIR/furia"

case ":${PATH}:" in
    *":${BIN_DIR}:"*) ;;
    *)
        echo
        echo "ATENÇÃO: ${BIN_DIR} não está no PATH desta sessão."
        echo "Adicione esta linha ao arquivo ~/.bashrc ou ~/.zshrc:"
        echo 'export PATH="$HOME/.local/bin:$PATH"'
        ;;
esac

echo
echo "FURIA ASCII instalado!"
echo "Execute: furia"
echo "Se o comando não for encontrado, abra um novo terminal ou execute:"
echo 'export PATH="$HOME/.local/bin:$PATH"'
