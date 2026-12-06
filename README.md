# Quiz Bíblico — Computador Linux

Passatempo Bíblico: perguntas dos 66 livros da Bíblia para jogar no computador, com o versículo e o aprendizado de cada resposta.

[![🐧 Baixar para Linux](https://img.shields.io/badge/%F0%9F%90%A7%20Baixar%20para%20Linux-QuizBiblico--Linux.tar.gz-6200EE?style=for-the-badge)](https://github.com/RomuloCSR/quiz-biblico-aplicativo-linux/releases/latest/download/QuizBiblico-Linux.tar.gz)

## 🐧 [Baixar para Linux (clique aqui)](https://github.com/RomuloCSR/quiz-biblico-aplicativo-linux/releases/latest/download/QuizBiblico-Linux.tar.gz)

**Grátis • Sem anúncios • Funciona sem internet • Não pede senha para usar**

## Usar em 3 passos (Ubuntu 24.04 ou mais novo)

1. Clique em **Baixar para Linux** acima. O arquivo `QuizBiblico-Linux.tar.gz` é baixado.
2. Na pasta *Downloads*, clique com o botão direito no arquivo → **Extrair aqui**.
3. Abra a pasta `QuizBiblico` e dê **dois cliques** em **`quiz-biblico`** (se perguntar, escolha **Executar**).

**Para pôr no menu de aplicativos (sem senha):** clique com o botão direito em `instalar-menu.sh` →
**Executar como programa**. Depois procure **Quiz Bíblico** no menu.

> **Aviso de segurança:** o Linux pode perguntar se você confia no arquivo ou se quer executá-lo. Escolha **Executar**
> (ou **Executar como programa**). Esse aviso aparece para todo programa baixado da internet. Não quer dizer que o
> programa tenha problema: ele não usa internet, não pede senha, não coleta dados e todo o código está aberto nesta página.

**Se não abrir**, abra o Terminal e rode (uma vez só; pede a senha do computador):

```
sudo apt install -y libwebkit2gtk-4.1-0
```

Se disser que o arquivo não é executável, no Terminal, dentro da pasta `QuizBiblico`:
`chmod +x quiz-biblico instalar-menu.sh desinstalar.sh`

**Para remover do menu e do computador**, no Terminal: `~/.local/share/quiz-biblico-app/desinstalar.sh`

## O que o app faz

- **1.338 perguntas** dos 66 livros da Bíblia.
- Jogue no **Geral**, no **Antigo Testamento**, no **Novo Testamento** ou **por livro**.
- 3 respostas e uma certa. Na dúvida, a **dica** mostra o versículo.
- Depois de responder, leia o **versículo** e o **aprendizado**.
- As perguntas não se repetem até saírem todas.
- **Placar** no fim de cada rodada e um próximo desafio, sempre um pouco maior.
- Cores e modo **claro ou escuro**. Botão **Indicar o app** copia o convite para colar no WhatsApp.
- Base: **Bíblia Almeida ARC-1911 · Versão 11/2026**.
- Grátis, sem anúncios, sem cadastro, sem coleta de dados e funciona sem internet.

## Links

- Site do projeto: [biblialivre.app.br/quiz-biblico](https://www.biblialivre.app.br/quiz-biblico/)
- Quiz Bíblico para celular Android: [quiz-biblico-celular-android-apk](https://github.com/RomuloCSR/quiz-biblico-celular-android-apk)
- Quiz Bíblico para computador Windows: [quiz-biblico-windows-app](https://github.com/RomuloCSR/quiz-biblico-windows-app)
- Versões anteriores: aba [Releases](https://github.com/RomuloCSR/quiz-biblico-aplicativo-linux/releases)

Doação espontânea para a obra via PIX: `21980934118`

---

## Para o desenvolvedor

Tudo o que o app precisa está neste repositório:

| Pasta | O que é |
|---|---|
| `ui/` | a tela do quiz (HTML, CSS, JS); `ui/dados/perguntas.js` é gerado |
| `perguntas/livros/` | as perguntas, um JSON por livro (fonte dos dados) |
| `linux/` | o app Linux (C + GTK 3 + WebKitGTK 4.1), scripts de montar, instalar no menu e testar |
| `ferramentas/` | gerar e conferir os dados, gerar o ícone, teste do sorteio |

Precisa (uma vez, no Ubuntu ou no WSL): `sudo apt install -y build-essential pkg-config libwebkit2gtk-4.1-dev python3`

Na raiz do repositório:

```
python3 -B ferramentas/gerar_dados_ui.py && python3 -B ferramentas/conferir_dados_ui.py
bash linux/empacotar.sh
```

O primeiro comando tem que terminar com `RESULTADO: OK, iguais`. O segundo compila e gera
`release-1.0/QuizBiblico-Linux.tar.gz` (fora do git) e mostra o SHA-256.

- Teste no WSLg (Windows): `wsl -e bash linux/testar-wslg.sh` (prints em `release-1.0/_capturas/`).
- Ícone: `powershell -ExecutionPolicy Bypass -File ferramentas\gerar-icone-linux.ps1` (no Windows, precisa do Edge; desenho em `ui/icone.svg`).
- Teste do sorteio: abra `ferramentas/teste-sorteio.html` no navegador.

Licença: [LICENSE](LICENSE).
