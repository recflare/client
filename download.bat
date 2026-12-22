@echo off
setlocal
cd /d "%~dp0"

echo === ZorpNet setup ===
echo You need Rec Room in your Steam library.
echo When the QR code appears, scan it with the Steam mobile app.

echo === Installing DepotDownloader ===
curl -s -f -L -o DepotDownloader.zip https://github.com/SteamRE/DepotDownloader/releases/download/DepotDownloader_3.4.0/DepotDownloader-windows-x64.zip || goto :error
if not exist "DepotDownloader" mkdir "DepotDownloader"
tar -xf DepotDownloader.zip -C DepotDownloader || goto :error
del DepotDownloader.zip

echo === Downloading Rec Room from Steam ===
DepotDownloader\DepotDownloader.exe -app 471710 -depot 471711 -manifest 6426603215211043630 -dir . -qr || goto :error

echo === Writing steam_appid.txt ===
>steam_appid.txt echo 480

echo === Installing BepInEx ===
curl -s -f -L -o BepInEx.zip https://github.com/BepInEx/BepInEx/releases/download/v6.0.0-pre.2/BepInEx-Unity.IL2CPP-win-x64-6.0.0-pre.2.zip || goto :error
tar -xf BepInEx.zip -C . || goto :error
del BepInEx.zip

echo === Installing the RecNet plugin ===
if not exist "BepInEx\plugins" mkdir "BepInEx\plugins"
curl -s -f -L -o "BepInEx\plugins\RecNetPlugin.dll" https://github.com/djdevin/recnet-plugin/releases/download/20230414.2/RecNetPlugin.dll || goto :error

echo === Done ===
pause
exit /b 0

:error
echo.
echo *** Setup failed. Take a screenshot of this window. ***
pause
exit /b 1
