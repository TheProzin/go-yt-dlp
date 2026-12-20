# go-yt-dlp

<p align="center">
  <img src="assets/icon.png" width="180" alt="go-yt-dlp">
</p>

Gerenciador desktop (Fyne) para o `yt-dlp`.

**Idiomas:** [English](README.md) · Português (Brasil) (este arquivo)

## Aviso legal e uso pessoal

Esta ferramenta foi criada para **uso pessoal e privado** e deve ser usada
apenas para baixar conteudos:

- de **dominio publico**;
- cuja **licenca permita** o download e/ou a redistribuicao;
- cujo download seja **expressamente autorizado** pelo autor ou pela plataforma;
- ou para os quais **voce detenha os direitos**.

O autor do go-yt-dlp **nao incentiva nem apoia** a violacao de direitos autorais
ou dos termos de servico de terceiros. Voce e o **unico responsavel** pelo uso
da ferramenta e pelo conteudo que baixar. O software e fornecido **"como esta"**,
sem garantias de qualquer natureza, e o autor nao se responsabiliza por qualquer
uso indevido, perda de dados ou consequencia legal decorrente do uso.

> Resumo: e uma ferramenta pessoal para conteudo livre/autorizado. Respeite os
> direitos autorais e os termos de cada site.

## O que faz

- Baixa uma ou varias URLs (uma por linha).
- Escolhe a pasta de saida e onde salvar os arquivos auxiliares.
- Qualidade: presets (Melhor, 1080p, 720p, 480p, somente audio MP3) e opcao de
  escolher formatos reais via `yt-dlp -J`.
- Preferencia por **H.264** (compativel com players antigos como VLC 3.x).
- Cookies do navegador (Chrome, Firefox, etc.) para login / anti-bot.
- Opcoes avancadas: legendas, miniatura, metadados/capitulos, nome e organizacao,
  playlists, rede (limite, proxy, tentativas) e arquivo para evitar duplicados.
- Historico persistente, diagnostico de dependencias e log em tempo real.
- **Downloads em paralelo**: concorrencia configuravel (padrao 5) para varios
  links e itens de playlist.
- Cancelamento mata a arvore de processos (inclusive `ffmpeg`).
- **Idioma da interface: ingles por padrao, pt-BR opcional** (Configuracoes → Idioma).

## Requisitos

- Go 1.25+ (apenas para compilar do fonte; o pacote pronto ja inclui o binario)
- `yt-dlp` no PATH ou em `~/.local/bin/yt-dlp` (ou `~/.config/yt-dlg/yt-dlp.real`)
- `deno` em `~/.deno/bin` (yt-dlp usa para resolver desafios JS / liberar 1080p)
- `ffmpeg` para mesclar audio/video e converter para MP3
- Navegador logado no YouTube (se usar cookies)

## Instalacao

### Ubuntu / Debian (.deb)

Baixe o `go-yt-dlp_1.1.0_amd64.deb` e instale com duplo clique ou:

```bash
sudo apt install ./go-yt-dlp_1.1.0_amd64.deb
```

Tambem funciona com `sudo dpkg -i go-yt-dlp_1.1.0_amd64.deb`.
Depois e so abrir **go-yt-dlp** no menu.

Para remover:

```bash
sudo apt remove go-yt-dlp
```

### Qualquer distro Linux (AppImage)

O AppImage e um arquivo unico, sem instalacao:

```bash
chmod +x go-yt-dlp-1.1.0-amd64.AppImage
./go-yt-dlp-1.1.0-amd64.AppImage
```

> Em distros sem FUSE 2, rode com `--appimage-extract-and-run`.
> No Ubuntu 24.04: `sudo apt install libfuse2t64` (ou use a opcao acima).

### Desenvolvimento

```bash
make build               # gera bin/go-yt-dlp
make run                 # compila e roda
make tidy                # go mod tidy
make vet                 # go vet ./...
make test                # go test ./...
make clean               # remove bin/ e dist/
```

### Gerar os pacotes (.deb + AppImage)

```bash
make package             # .deb + AppImage (requer dpkg-deb; baixa o appimagetool na 1a vez)
make deb                 # apenas o .deb
make appimage            # apenas o AppImage
# saida em dist/:
#   go-yt-dlp_1.1.0_amd64.deb
#   go-yt-dlp-1.1.0-amd64.AppImage
```

A variavel `VERSION` pode ser sobrescrita, ex.: `make package VERSION=1.2.0`.
Tambem e possivel chamar `./package.sh [deb|appimage|all]` direto.

## Onde salvar os arquivos

Tudo parte da **pasta de videos** escolhida na aba Baixar. Por padrao, os
arquivos auxiliares vao para subpastas automaticas:

```
<Videos>/<nome do video>
<Videos>/legendas/...
<Videos>/miniaturas/...
<Videos>/metadados/...
```

A pasta `metadados/` e usada quando **Salvar arquivo de metadados (.info.json)** estiver marcado.
Os nomes das subpastas podem ser alterados em **Configuracoes**.

## Persistencia

- `~/.config/go-yt-dlp/settings.json` - preferencias (incluindo idioma).
- `~/.config/go-yt-dlp/history.json` - historico (permissao 0600).
- `~/.config/go-yt-dlp/.lock` - trava de instancia unica.
- `~/.config/go-yt-dlp/download-archive.txt` - arquivo de downloads (se ativado).

## Observacoes

- O binario do yt-dlp e localizado nesta ordem: `$YTDLP_BIN`, `~/.local/bin/yt-dlp`,
  `~/.config/yt-dlg/yt-dlp.real`, `~/.config/yt-dlg/yt-dlp`, depois `PATH`.
- A aplicacao passa `--ignore-config`, entao ela nao herda o `~/.config/yt-dlp/config`.
- O app exige login no navegador para videos com checagem anti-bot do YouTube.
- Playlists completas sao expandidas em videos individuais para baixar em
  paralelo; campos de template especificos de playlist podem ficar indisponiveis.
