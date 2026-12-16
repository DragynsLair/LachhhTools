@echo off
setlocal EnableDelayedExpansion
rem Builds LachhhTools with HARMAN's AIR SDK (https://airsdk.harman.com/download).
rem Usage: build.bat   (uses AIR_SDK, or C:\AIRSDK if AIR_SDK is not set)
rem Output: build\LachhhTools\LachhhTools.exe  (carries its own AIR runtime, no install needed)

if "%AIR_SDK%"=="" set AIR_SDK=C:\AIRSDK
if not exist "%AIR_SDK%\bin\adt.bat" (
  echo Can't find the AIR SDK in "%AIR_SDK%".
  echo Download it from https://airsdk.harman.com/download, unzip it, then run:
  echo   set AIR_SDK=C:\path\to\AIRSDK
  echo   build.bat
  exit /b 1
)

cd /d "%~dp0"
if not exist build\stage mkdir build\stage

echo === 1/3 Compiling the OBS alerts window (lachhhtools_widget.swf) ===
call "%AIR_SDK%\bin\amxmlc.bat" ^
  -source-path+=platform\xSplitWidget\src ^
  -library-path+=platform\xSplitWidget\lib ^
  -default-size=1280,720 ^
  -default-frame-rate=60 ^
  -output build\stage\lachhhtools_widget.swf ^
  platform\xSplitWidget\src\com\flashinit\ReleaseDonationInitWithoutNews.as
if errorlevel 1 (
  echo Compiling the alerts window failed.
  exit /b 1
)

echo === 2/3 Compiling LachhhTools (LachhhTools.swf) ===
call "%AIR_SDK%\bin\amxmlc.bat" ^
  -source-path+=src ^
  -library-path+=lib ^
  -default-size=1280,720 ^
  -default-frame-rate=60 ^
  -output build\stage\LachhhTools.swf ^
  src\com\flashinit\StandaloneInit.as
if errorlevel 1 (
  echo Compiling LachhhTools failed.
  exit /b 1
)

if not exist cert.p12 (
  echo === Creating a self-signed certificate: cert.p12 ===
  echo Pick a password and keep it: every future build needs the same one.
  set /p CERT_PASS=Certificate password: 
  call "%AIR_SDK%\bin\adt.bat" -certificate -cn LachhhTools 2048-RSA cert.p12 !CERT_PASS!
  if errorlevel 1 exit /b 1
)

echo === 3/3 Packaging ===
if exist build\LachhhTools rmdir /s /q build\LachhhTools
call "%AIR_SDK%\bin\adt.bat" -package ^
  -storetype pkcs12 -keystore cert.p12 ^
  -target bundle build\LachhhTools ^
  bin\LachhhTools-app.xml ^
  -C build\stage LachhhTools.swf lachhhtools_widget.swf ^
  -C bin CustomAnimationExamples ^
  -e docs\Logos\Logos16.png icons\Logos16.png ^
  -e docs\Logos\Logos32_2.png icons\Logos32_2.png ^
  -e docs\Logos\Logos48_2.png icons\Logos48_2.png ^
  -e docs\Logos\Logo128x128.png icons\Logo128x128.png
if errorlevel 1 (
  echo Packaging failed.
  exit /b 1
)

echo.
echo Done: build\LachhhTools\LachhhTools.exe
