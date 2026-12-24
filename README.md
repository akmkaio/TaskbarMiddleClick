# TaskbarMiddleClick

[![Build and Release](https://github.com/akmkaio/TaskbarMiddleClick/actions/workflows/build.yml/badge.svg)](https://github.com/akmkaio/TaskbarMiddleClick/actions/workflows/build.yml)
[![Latest Release](https://img.shields.io/github/v/release/akmkaio/TaskbarMiddleClick?label=download)](https://github.com/akmkaio/TaskbarMiddleClick/releases/latest)

Um utilitário pequeno para Windows 10 e Windows 11: **clique com o botão do meio do mouse em uma área vazia da barra de tarefas para mostrar a área de trabalho**.

O projeto nasceu de uma necessidade pessoal: recuperar no Windows uma interação simples que fazia falta no uso diário.

## Download

Acesse **[Releases](https://github.com/akmkaio/TaskbarMiddleClick/releases)** e baixe o arquivo `TaskbarMiddleClick-Setup-<versão>.exe` mais recente.

O instalador configura o aplicativo para o usuário atual, sem exigir privilégios de administrador.

## Recursos

- Mostra a área de trabalho com o clique do botão do meio em uma área vazia da barra de tarefas.
- Não interfere intencionalmente nos cliques sobre botões, aplicativos ou área de notificações.
- Compatível com Windows 10 e Windows 11 (64 bits).
- Pode iniciar automaticamente quando o usuário entra no Windows.
- Instalação e remoção pelo instalador padrão do Windows.
- Não precisa de .NET, Python ou runtimes adicionais: o executável é compilado com o runtime C/C++ integrado.

## Instalação

1. Baixe o instalador na página de [Releases](https://github.com/akmkaio/TaskbarMiddleClick/releases).
2. Execute `TaskbarMiddleClick-Setup-<versão>.exe`.
3. Na instalação, escolha se deseja iniciar o programa automaticamente com o Windows.
4. Conclua a instalação. O programa pode ser iniciado ao final do assistente.

> **Aviso do Windows:** o executável e o instalador não são assinados digitalmente. Dependendo das configurações de segurança e da reputação do arquivo, o Microsoft Defender SmartScreen pode exibir um aviso. Confira se o arquivo foi baixado deste repositório antes de decidir executá-lo.

## Como funciona

O aplicativo permanece em segundo plano e monitora cliques do mouse. Quando detecta o botão do meio sobre uma região vazia da barra de tarefas, envia o atalho `Win + D`, que é o comando nativo do Windows para mostrar a área de trabalho.

O programa não cria janela principal nem ícone na área de notificação. Para encerrá-lo, finalize `TaskbarMiddleClick.exe` no Gerenciador de Tarefas.

## Inicialização automática

A opção pode ser marcada durante a instalação. Ela cria um atalho na pasta de Inicialização do usuário atual. Desmarcá-la remove o atalho antigo e não cria um novo.

## Desinstalação

Use **Configurações do Windows → Aplicativos → Aplicativos instalados → TaskbarMiddleClick → Desinstalar**.

O desinstalador encerra o processo, remove os arquivos instalados e elimina o atalho de inicialização criado pelo aplicativo.

## Compilação

O código-fonte está em C++ e usa APIs nativas do Windows. Para compilar manualmente, abra um terminal de desenvolvedor do Visual Studio (x64) e execute:

```powershell
cl.exe /nologo /O2 /MT /EHsc /DUNICODE /D_UNICODE TaskbarMiddleClick.cpp /link /SUBSYSTEM:WINDOWS user32.lib /OUT:TaskbarMiddleClick.exe
```

Para gerar o instalador localmente, instale o [Inno Setup](https://jrsoftware.org/isinfo.php), compile o executável para a pasta `build` e abra `TaskbarMiddleClick.iss` no compilador do Inno Setup.

## Releases e automação

O GitHub Actions compila o executável e o instalador a cada atualização da branch `main`, disponibilizando o instalador como artefato da execução.

Para publicar uma versão:

1. Abra a aba **Actions** do repositório.
2. Selecione **Build and Release** e clique em **Run workflow**.
3. Informe uma versão no formato `MAJOR.MINOR.PATCH` (por exemplo, `1.0.0`).
4. Execute o workflow. Ele cria a tag, publica o Release e anexa o instalador e o arquivo de checksum SHA-256.

Use um número de versão novo a cada publicação.

## Escopo

Este é um projeto pequeno, mantido principalmente para uso pessoal. Não há atualização automática dentro do aplicativo; novas versões são disponibilizadas na página de Releases.

---

# English

A small Windows 10/11 utility: **middle-click an empty area of the taskbar to show the desktop**.

Download the latest `TaskbarMiddleClick-Setup-<version>.exe` from [Releases](https://github.com/akmkaio/TaskbarMiddleClick/releases).

The installer is per-user and does not require administrator privileges. It can create a Startup shortcut, adds a Start Menu shortcut, and provides a normal Windows uninstaller.

The app runs quietly in the background. It monitors mouse clicks and sends the native `Win + D` shortcut only when the middle button is clicked over an apparently empty taskbar area.

The binaries are not digitally signed. Windows SmartScreen may therefore show a warning depending on local security settings and file reputation. Verify that downloads come from this repository.

This project is primarily maintained for personal use. There is no in-app auto-update mechanism; releases are published on GitHub.
