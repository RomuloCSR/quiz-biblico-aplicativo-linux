#!/bin/bash
# Teste no WSLg: extrai o pacote, abre o quiz-biblico, salva o print da tela e fecha sozinho.
# Uso (PowerShell, na raiz do repositório): wsl -e bash linux/testar-wslg.sh
set -e
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"  # raiz do repositório
PACOTE="$RAIZ/release-1.1/QuizBiblico-Linux.tar.gz"
CAPT="$RAIZ/release-1.1/_capturas"
T="$HOME/kc-quiz-linux-repo-teste"
rm -rf "$T"; mkdir -p "$T" "$CAPT"
tar -xzf "$PACOTE" -C "$T"
cd "$T/QuizBiblico"
ls -l
export DISPLAY="${DISPLAY:-:0}" WAYLAND_DISPLAY="${WAYLAND_DISPLAY:-wayland-0}" XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/mnt/wslg/runtime-dir}"
echo "== ldd (faltando):"; ldd ./quiz-biblico | grep "not found" || echo "nada faltando"
QUIZ_CAPTURA="$CAPT/01-linux-inicio.png" timeout 40 ./quiz-biblico 2>/dev/null || true
QUIZ_CAPTURA="$CAPT/02-linux-mateus.png" timeout 40 ./quiz-biblico '#quiz/livro-40' 2>/dev/null || true
ls -l "$CAPT"/*.png
echo "== localStorage guardado em ~/.local/share/quiz-biblico:"
find "$HOME/.local/share/quiz-biblico" -type f | head -5
