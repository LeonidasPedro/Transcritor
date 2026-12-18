@echo off
title Transcritor (teste) - feche esta janela para encerrar
cd /d "%~dp0bin"
set PATH=%~dp0bin;%PATH%
echo Iniciando... o navegador vai abrir em alguns segundos.
start "" cmd /c "timeout /t 4 >nul & start http://127.0.0.1:8080"
whisper-server.exe -m "%~dp0modelo\ggml-small.bin" -l pt --host 127.0.0.1 --port 8080 --convert
pause
