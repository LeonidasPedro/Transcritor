#!/usr/bin/env bash
# Monta a pasta Transcritor-Teste e o Transcritor-Teste.zip a partir das fontes oficiais.
# Uso (Linux/macOS/WSL): ./montar-zip.sh
# Requer: curl, unzip, zip
set -euo pipefail

cd "$(dirname "$0")"
DL=dl
P=Transcritor-Teste

mkdir -p "$DL"
[ -f "$DL/whisper-bin-x64.zip" ] || curl -fL -o "$DL/whisper-bin-x64.zip" \
  https://github.com/ggml-org/whisper.cpp/releases/download/b5907/whisper-bin-x64.zip
[ -f "$DL/ffmpeg.zip" ] || curl -fL -o "$DL/ffmpeg.zip" \
  https://github.com/BtbN/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-win64-lgpl.zip
[ -f "$DL/ggml-small.bin" ] || curl -fL -o "$DL/ggml-small.bin" \
  https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-small.bin

rm -rf "$P" "$P.zip"
mkdir -p "$P/bin" "$P/modelo"
unzip -q -j "$DL/whisper-bin-x64.zip" 'Release/whisper-server.exe' 'Release/whisper.dll' 'Release/ggml*.dll' -d "$P/bin"
unzip -q -j "$DL/ffmpeg.zip" 'ffmpeg-master-latest-win64-lgpl/bin/ffmpeg.exe' -d "$P/bin"
cp "$DL/ggml-small.bin" "$P/modelo/"
cp INICIAR.bat LEIA-ME.txt "$P/"

zip -qr "$P.zip" "$P"
(cd "$P" && find . -type f -exec sha256sum {} + | sort -k2)
echo "Pronto: $P.zip"
