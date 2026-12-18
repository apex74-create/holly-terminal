@echo off
REM Apex Holly WiFi SDR — joins the three download parts, unzips, opens the folder.
REM Keep this file in the same folder as the three .zip.00/.01/.02 parts, then double-click.
cd /d "%~dp0"
echo Joining parts...
copy /b ApexHollyWifiSdr-win32-x64.zip.00 + ApexHollyWifiSdr-win32-x64.zip.01 + ApexHollyWifiSdr-win32-x64.zip.02 ApexHollyWifiSdr-win32-x64.zip
if errorlevel 1 ( echo Join failed - are all three parts in this folder? & pause & exit /b 1 )
echo Unzipping...
powershell -NoProfile -Command "Expand-Archive -Force ApexHollyWifiSdr-win32-x64.zip ."
if errorlevel 1 ( echo Unzip failed. & pause & exit /b 1 )
echo Done. Opening the folder - double-click ApexHollyWifiSdr.exe inside it.
start "" "ApexHollyWifiSdr-win32-x64"
pause
