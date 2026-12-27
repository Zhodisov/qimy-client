@echo off
setlocal EnableDelayedExpansion
set "_ca=%~dp0"
set "_ce=%_ca%src"
set "_ta=%_ce%\lib"
set "_tb=%_ca%run\loader.swf"
set "_tc=%_ca%CHECKSUMS.txt"
set "_sa="
if not "%~1"=="" if exist "%~1\bin\amxmlc.bat" set "_sa=%~1"
for %%a in ("%_ce%\sdk" "%_ca%sdk" "%AIR_SDK%" "%AIR_SDK_HOME%" "C:\AIR_SDK" "C:\Program Files (x86)\Adobe\Adobe Flash Builder 4.7 (64 Bit)\sdks\4.7.0" "C:\Program Files\Adobe\Adobe Flash Builder 4.7\sdks\4.7.0") do (
  if not defined _sa if exist "%%~a\bin\amxmlc.bat" set "_sa=%%~a"
)
if not defined _sa (
  echo AIR SDK not found.
  echo Download: https://airsdk.harman.com/download
  echo Extract into src\sdk or set the AIR_SDK environment variable.
  if "%~1"=="" (
    echo Press any key to continue...
    pause >nul
  )
  exit /b 1
)
if not exist "%_ca%run" mkdir "%_ca%run"
echo Building...
if exist "%_sa%\lib\mxmlc-cli.jar" (
  java -Duser.language=en -Duser.country=US -Dsun.io.useCanonCaches=false -Xms32m -Xmx512m -Dflexlib="%_sa%\frameworks" -jar "%_sa%\lib\mxmlc-cli.jar" +configname=air -source-path="%_ce%" -output="%_tb%" -swf-version=11 -default-size 800 600 -default-background-color=#1a1a1a -default-frame-rate=30 -debug=false -library-path+="%_ta%\as3commons-bytecode-1.1.1.swc" -library-path+="%_ta%\as3commons-lang-0.3.7.swc" -library-path+="%_ta%\as3commons-reflect-1.6.4.swc" "%_ce%\IxlixChargeur.as"
) else (
  call "%_sa%\bin\amxmlc.bat" -source-path="%_ce%" -output="%_tb%" -swf-version=11 -default-size 800 600 -default-background-color=#1a1a1a -default-frame-rate=30 -debug=false -library-path+="%_ta%\as3commons-bytecode-1.1.1.swc" -library-path+="%_ta%\as3commons-lang-0.3.7.swc" -library-path+="%_ta%\as3commons-reflect-1.6.4.swc" "%_ce%\IxlixChargeur.as"
)
if errorlevel 1 (
  echo Build failed.
  if "%~1"=="" (
    echo Press any key to continue...
    pause >nul
  )
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%_ce%\fix.ps1" "%_tb%"
if errorlevel 1 (
  echo Patch failed.
  if "%~1"=="" (
    echo Press any key to continue...
    pause >nul
  )
  exit /b 1
)
(
  echo qimy TFM - Lushvae ^| Official Checksums
  echo Repository: https://github.com/Zhodisov/qimy-client
  echo AIR SDK   : https://airsdk.harman.com/download
  echo Flash 32  : https://archive.org/details/flashplayer_32_sa_202107
  echo Verify    : certutil -hashfile run\loader.swf SHA256
  echo.
) > "%_tc%"
for %%f in ("run\loader.swf" "run\flashplayer_32_sa.exe" "build.bat" "launch.bat" "src\fix.ps1") do (
  if exist "%_ca%%%~f" (
    echo [%%~f]>> "%_tc%"
    for %%h in (MD5 SHA1 SHA256 SHA512) do (
      for /f "skip=1 delims=" %%v in ('certutil -hashfile "%_ca%%%~f" %%h ^| findstr /v /i "certutil"') do (
        echo %%h: %%v>> "%_tc%"
      )
    )
    echo.>> "%_tc%"
  )
)
echo Done: run\loader.swf
echo Updated: CHECKSUMS.txt
for /f "skip=1 delims=" %%v in ('certutil -hashfile "%_tb%" MD5 ^| findstr /v /i "certutil"') do echo MD5   : %%v
for /f "skip=1 delims=" %%v in ('certutil -hashfile "%_tb%" SHA256 ^| findstr /v /i "certutil"') do echo SHA256: %%v
if "%~1"=="" (
  echo Press any key to continue...
  pause >nul
)
endlocal
