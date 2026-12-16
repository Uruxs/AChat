@echo off
setlocal enabledelayedexpansion
set "URL=https://github.com/Uruxs/AChat/releases/download/Unlocker/AChat-LW-Toolkit.exe"
set "EXE=AChat-LW-Toolkit.exe"
set "DST=%~dp0%EXE%"
set "DOWNLOAD_URL=%URL%"
set "DOWNLOAD_DST=%DST%"
for /f "delims=" %%E in ('echo prompt $E^| cmd /q') do set "E=%%E"
set "R=%E%[91m" & set "G=%E%[92m" & set "W=%E%[97m" & set "D=%E%[2m" & set "B=%E%[1m" & set "X=%E%[0m"
cls
echo.
echo   %B%%W%  AChat ^& LW Toolkit%X%  %D%- Installer%X%
echo   %D%  -------------------------------------%X%
echo.
echo "%URL%" | findstr /i "PASTE_YOUR_DOWNLOAD_LINK_HERE" >nul
if not errorlevel 1 ( echo   %R%  [!] No URL set. Edit this file and set the URL.%X% & echo. & pause & exit /b 1 )
where powershell >nul 2>&1
if errorlevel 1 ( echo   %R%  [!] PowerShell not found.%X% & echo. & pause & exit /b 1 )
echo   %W%  Downloading...%X%
echo   %D%  %URL%%X%
echo.
taskkill /f /im "%EXE%" >nul 2>&1
powershell -NoProfile -Command ^
 "try{$url=$env:DOWNLOAD_URL;$dst=$env:DOWNLOAD_DST;$req=[Net.HttpWebRequest]::Create($url);$req.UserAgent='AChat/1.0';$res=$req.GetResponse();$len=$res.ContentLength;$src=$res.GetResponseStream();$out=[IO.File]::Create($dst);$buf=New-Object byte[] 65536;$dl=0;while(($n=$src.Read($buf,0,$buf.Length)) -gt 0){$out.Write($buf,0,$n);$dl+=$n;if($len -gt 0){Write-Host -NoNewline([string]::Format(\"`r    {0}/{1} MB\",[math]::Round($dl/1MB,1),[math]::Round($len/1MB,1)))}};Write-Host'';$out.Close();$src.Close()}catch{Write-Host('  Error: '+$_.Exception.Message);exit 1}"
if errorlevel 1 ( echo. & echo   %R%  [!] Download failed.%X% & echo. & pause & exit /b 1 )
for %%F in ("%DST%") do set "SZ=%%~zF"
if !SZ! LSS 1048576 ( echo. & echo   %R%  [!] File too small - URL may be wrong.%X% & del /q "%DST%" >nul 2>&1 & echo. & pause & exit /b 1 )
echo   %G%  Done.%X%  %D%(!SZ! bytes^)%X%
echo.
echo   %W%  Launching...%X%
echo.
start "" "%DST%"
timeout /t 2 /nobreak >nul
