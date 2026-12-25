# FURIA 2026 — ASCII Terminal

Um banner ASCII de fã para exibir a FURIA CS2 no terminal Linux.

- Feito em Python 3.
- Não instala dependências Python.
- Funciona offline depois de instalado.
- Não altera configurações do Fastfetch.
- Instala o comando `furia` em `~/.local/bin`.

> **Aviso:** projeto independente e não oficial. Não é afiliado, patrocinado ou aprovado pela FURIA. A escalação e as nacionalidades mostradas são dados estáticos e podem ficar desatualizados. Confira-os antes de publicar ou reutilizar.

## Requisitos

- Linux
- Python 3
- Terminal com suporte a cores ANSI

## Instalação

Clone o repositório e execute o instalador:

```bash
git clone https://github.com/SEU-USUARIO/furia-ascii.git
cd furia-ascii
bash install.sh
```

Depois:

```bash
furia
```

Se `furia` não for encontrado, adicione `~/.local/bin` ao PATH:

```bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

Para Zsh, use `~/.zshrc` no lugar de `~/.bashrc`.

## Instalação com um único comando

Depois de publicar este repositório no GitHub, substitua `SEU-USUARIO` pelo seu nome de usuário:

```bash
curl -fsSL https://raw.githubusercontent.com/SEU-USUARIO/furia-ascii/main/install.sh | bash
```

O comando acima só funcionará depois que o repositório estiver público e os arquivos estiverem na branch `main`.

## Desinstalação

```bash
rm -f ~/.local/bin/furia
```

## Licença

MIT. Veja [LICENSE](LICENSE).
