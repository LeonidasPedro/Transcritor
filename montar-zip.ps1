# Monta a pasta Transcritor-Teste e o Transcritor-Teste.zip a partir das fontes oficiais.
# Uso no Windows: clique com o botao direito neste arquivo > "Executar com o PowerShell"
# ou, num terminal PowerShell nesta pasta:
#   powershell -ExecutionPolicy Bypass -File .\montar-zip.ps1
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
Set-Location $PSScriptRoot

$DL = 'dl'
$P  = 'Transcritor-Teste'
New-Item -ItemType Directory -Force $DL | Out-Null

$fontes = @{
  'whisper-bin-x64.zip' = 'https://github.com/ggml-org/whisper.cpp/releases/download/b5907/whisper-bin-x64.zip'
  'ffmpeg.zip'          = 'https://github.com/BtbN/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-win64-lgpl.zip'
  'ggml-small.bin'      = 'https://huggingface.co/ggerganov/whisper.cpp/resolve/main/ggml-small.bin'
}
foreach ($nome in $fontes.Keys) {
  $destino = Join-Path $DL $nome
  if (-not (Test-Path $destino)) {
    Write-Host "Baixando $nome ..."
    Invoke-WebRequest -Uri $fontes[$nome] -OutFile $destino
  }
}

Remove-Item -Recurse -Force $P, "$P.zip" -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force "$P\bin", "$P\modelo" | Out-Null

$tmp = Join-Path $DL 'extraido'
Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
Expand-Archive "$DL\whisper-bin-x64.zip" "$tmp\whisper"
Expand-Archive "$DL\ffmpeg.zip" "$tmp\ffmpeg"
Copy-Item "$tmp\whisper\Release\whisper-server.exe", "$tmp\whisper\Release\whisper.dll" "$P\bin"
Copy-Item "$tmp\whisper\Release\ggml*.dll" "$P\bin"
Copy-Item "$tmp\ffmpeg\ffmpeg-master-latest-win64-lgpl\bin\ffmpeg.exe" "$P\bin"
Copy-Item "$DL\ggml-small.bin" "$P\modelo"
Copy-Item INICIAR.bat, LEIA-ME.txt $P
Remove-Item -Recurse -Force $tmp

Compress-Archive -Path $P -DestinationPath "$P.zip"
Get-ChildItem -Recurse -File $P | Get-FileHash -Algorithm SHA256 | Format-Table Hash, Path -AutoSize
Write-Host "Pronto: $P.zip"
