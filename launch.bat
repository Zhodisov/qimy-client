@echo off
setlocal
set "_ca=%~dp0run\loader.swf"
set "_ce=%~dp0run\flashplayer_32_sa.exe"
if not exist "%_ca%" (
  echo Missing run\loader.swf. Run build.bat first.
  echo Press any key to continue...
  pause >nul
  exit /b 1
)
if not exist "%_ce%" (
  echo Missing run\flashplayer_32_sa.exe.
  echo Download: https://archive.org/details/flashplayer_32_sa_202107
  echo Press any key to continue...
  pause >nul
  exit /b 1
)
start "" "%_ce%" "%_ca%"
endlocal
