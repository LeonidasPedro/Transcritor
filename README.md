# Transcritor (versão de teste)

Programa para **transformar gravações de áudio em texto** (transcrição), em português, no seu próprio computador com Windows.

- **Tudo acontece no seu computador.** O áudio não é enviado para a internet, nem para nenhuma empresa ou servidor. Depois de baixado, o programa funciona até com a internet desligada.
- **Não precisa instalar nada** nem pedir senha de administrador ou ajuda da TI.
- **É gratuito e de código aberto.** Qualquer pessoa pode conferir como ele funciona (veja "Como conferir que é seguro", no fim desta página).

> ⚠️ Esta é uma **versão de teste**. A tela do programa ainda está em inglês.

## O que é isto, exatamente

O Transcritor **não é um programa novo**. Ele é só um atalho (o arquivo `INICIAR.bat`, com poucas linhas) que liga uma ferramenta que já existe, o **whisper.cpp**, já configurada para português, e abre a página dela no navegador. O pacote junta tudo que é preciso para isso numa pasta só, pronta para usar.

**O que é o Whisper:** é um modelo de inteligência artificial de reconhecimento de fala, criado pela OpenAI e publicado em 2022 como código aberto. Ele "ouve" um áudio e escreve o que foi falado, em dezenas de idiomas, incluindo português.

- Anúncio oficial: https://openai.com/index/whisper/
- Código original: https://github.com/openai/whisper
- Artigo científico: https://arxiv.org/abs/2212.04356

**O que é o whisper.cpp:** é uma versão do Whisper reescrita para rodar de forma leve em computadores comuns, sem placa de vídeo e sem precisar instalar Python. Também é de código aberto, mantida pela comunidade (projeto ggml). É ela que faz a transcrição de fato.

- Código e downloads: https://github.com/ggml-org/whisper.cpp
- Modelos prontos para usar: https://huggingface.co/ggerganov/whisper.cpp

Ou seja: quem transcreve é o Whisper, rodando pelo whisper.cpp. O Transcritor só facilita abrir.

---

## Como baixar (passo a passo)

Você **não precisa** criar conta nem entender nada desta página.

1. Nesta página, procure no lado direito a seção **"Releases"** e clique nela.
   (Se não encontrar, role a página até o fim ou acesse o link direto: `https://github.com/LeonidasPedro/Transcritor/releases`)
2. Na versão mais recente, clique em **`Transcritor-Teste.zip`** para baixar. O arquivo tem cerca de 500 MB, então pode demorar alguns minutos.
3. Abra a pasta **Downloads** do seu computador.
4. Clique com o botão direito em `Transcritor-Teste.zip` e escolha **"Extrair tudo..."** e depois **"Extrair"**.
   - **Importante:** não abra o programa de dentro do arquivo zip. Extraia primeiro.

## Como usar

1. Entre na pasta que foi extraída (`Transcritor-Teste`).
2. Clique duas vezes em **`INICIAR.bat`**.
3. Se aparecer uma tela azul dizendo **"O Windows protegeu o computador"**:
   clique em **"Mais informações"** e depois em **"Executar assim mesmo"**.
   (Esse aviso aparece em todo programa novo que não é de uma grande empresa. Não é vírus.)
4. Uma janela preta vai abrir. **Não feche essa janela** enquanto estiver usando o programa.
5. Depois de alguns segundos, o navegador (Chrome, Edge etc.) abre sozinho com a página do Transcritor.
   - Essa página funciona **dentro do seu computador**, não é um site da internet.
   - Se o navegador não abrir, abra-o você mesmo e digite na barra de endereço: `127.0.0.1:8080`
6. Clique em **"Escolher arquivo"** (ou "Choose File"), selecione sua gravação e clique em **"Submit"**.
7. Aguarde. O texto aparece na tela. Áudios longos podem levar vários minutos.
8. Para encerrar, feche a janela preta.

Formatos aceitos: mp3, wav, m4a, ogg e a maioria dos áudios gravados no celular.

---

## Como conferir que é seguro

- **Teste você mesmo:** desligue o Wi‑Fi e o cabo de internet e faça uma transcrição. Ela funciona normalmente, o que prova que nada sai do seu computador.
- **Código aberto:** tudo que o programa usa é público e pode ser auditado por qualquer pessoa:

| Parte | O que faz | Origem |
|---|---|---|
| `INICIAR.bat` | Liga o programa e abre o navegador. Está neste repositório, pode ser lido em qualquer editor de texto. | este repositório |
| `whisper-server.exe` e DLLs | Faz a transcrição | [whisper.cpp](https://github.com/ggml-org/whisper.cpp), versão [b5907](https://github.com/ggml-org/whisper.cpp/releases/tag/b5907) |
| `ggml-small.bin` | Modelo de reconhecimento de fala (Whisper small, da OpenAI) | [Hugging Face – ggerganov/whisper.cpp](https://huggingface.co/ggerganov/whisper.cpp) |
| `ffmpeg.exe` | Converte mp3, m4a etc. para o formato que o transcritor lê | [FFmpeg](https://ffmpeg.org/) (build [BtbN, LGPL](https://github.com/BtbN/FFmpeg-Builds)) |

O programa só "escuta" o endereço `127.0.0.1`, que significa "este computador". Outros computadores da rede ou da internet não conseguem acessá-lo.

### Conferir os arquivos (para quem quer auditar)

O arquivo [`SHA256SUMS.txt`](SHA256SUMS.txt) traz a "impressão digital" (hash SHA-256) de cada arquivo do zip. Se um único byte for alterado, a impressão digital muda.

Para ver a impressão digital de um arquivo no Windows, abra o PowerShell na pasta do programa e digite, por exemplo:

```
Get-FileHash .\bin\whisper-server.exe
```

O resultado deve ser igual à linha correspondente do `SHA256SUMS.txt`.

Para montar o zip do zero, baixando tudo das fontes oficiais acima, use o script:

- **Windows:** [`montar-zip.ps1`](montar-zip.ps1). Clique com o botão direito nele e escolha "Executar com o PowerShell", ou rode `powershell -ExecutionPolicy Bypass -File .\montar-zip.ps1`
- **Linux, macOS ou WSL:** [`montar-zip.sh`](montar-zip.sh)

Os arquivos gerados têm as mesmas impressões digitais do `SHA256SUMS.txt`. O ffmpeg é a exceção: a fonte dele é sempre a versão mais recente, então o hash dele pode mudar com o tempo.

### Montar a pasta manualmente

1. Baixe [`whisper-bin-x64.zip`](https://github.com/ggml-org/whisper.cpp/releases/download/b5907/whisper-bin-x64.zip) e coloque o conteúdo em `bin\`.
2. Baixe [`ffmpeg-master-latest-win64-lgpl.zip`](https://github.com/BtbN/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-win64-lgpl.zip) e copie `ffmpeg.exe` para `bin\`.
3. Baixe [`ggml-small.bin`](https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-small.bin) para `modelo\`.
4. Coloque `INICIAR.bat` ao lado das pastas `bin` e `modelo`.
