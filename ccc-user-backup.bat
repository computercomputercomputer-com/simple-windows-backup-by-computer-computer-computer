@echo off
title Computer Computer Computer - User Backup
color 0A

echo =====================================================
echo        Computer Computer Computer - User Backup
echo =====================================================
echo.
echo Website: https://computercomputercomputer.com
echo.
echo This script backs up the current Windows user's files.
echo.
echo You can press CTRL+C to cancel.
echo You can run it again later.
echo Only new or changed files will be copied.
echo.

echo Detecting backup drive...
for /f "tokens=1" %%D in ('powershell -NoProfile -Command "Get-CimInstance Win32_LogicalDisk | Where-Object {$_.DriveType -eq 2} | Select-Object -First 1 -ExpandProperty DeviceID"') do set DETECTED=%%D

if "%DETECTED%"=="" (
    echo No removable USB drive was automatically detected.
    set /p DEST=Enter backup drive letter, example E: 
) else (
    echo Detected backup drive: %DETECTED%
    set /p DEST=Press ENTER to use %DETECTED% or type another drive letter, example E: 
    if "%DEST%"=="" set DEST=%DETECTED%
)

if not exist "%DEST%\" (
    echo.
    echo ERROR: Drive %DEST% was not found.
    echo Please check the drive letter and run the script again.
    pause
    exit /b
)

set SOURCE=C:\Users\%USERNAME%
set BACKUP=%DEST%\CCC-Backups\%COMPUTERNAME%\%USERNAME%
set LOG=%BACKUP%\backup-log.txt
set REPORT=%BACKUP%\backup-summary.txt

mkdir "%BACKUP%" 2>nul

echo.
echo Estimating user data size...
echo This may take a few minutes on large machines.
echo.

powershell -NoProfile -Command "$p='%SOURCE%'; $size=(Get-ChildItem $p -Recurse -Force -ErrorAction SilentlyContinue | Where-Object { $_.FullName -notlike '*\AppData\Local\Temp*' -and $_.FullName -notlike '*\AppData\Local\Microsoft\Windows\INetCache*' -and !$_.PSIsContainer } | Measure-Object Length -Sum).Sum; if ($size) { '{0:N2} GB estimated source data' -f ($size / 1GB) } else { 'Unable to estimate size' }"

echo.
echo Backup destination:
echo %BACKUP%
echo.
echo IMPORTANT:
echo Do not wipe or reinstall this computer until you have checked the backup.
echo.
pause

echo Backup started: %date% %time% > "%REPORT%"
echo Computer: %COMPUTERNAME% >> "%REPORT%"
echo User: %USERNAME% >> "%REPORT%"
echo Source: %SOURCE% >> "%REPORT%"
echo Destination: %BACKUP% >> "%REPORT%"
echo. >> "%REPORT%"

echo.
echo =====================================================
echo Starting backup...
echo Robocopy will show file progress, copied data and ETA.
echo =====================================================
echo.

robocopy "%SOURCE%" "%BACKUP%" ^
/E /Z /MT:8 /R:2 /W:5 /XJ /FFT /ETA /V /BYTES ^
/XA:SH ^
/XD ^
"%SOURCE%\AppData\Local\Temp" ^
"%SOURCE%\AppData\Local\Microsoft\Windows\INetCache" ^
"%SOURCE%\AppData\Local\Microsoft\Windows\Temporary Internet Files" ^
"%SOURCE%\AppData\Local\Microsoft\Windows\WebCache" ^
"%SOURCE%\AppData\Local\Google\Chrome\User Data\Default\Cache" ^
"%SOURCE%\AppData\Local\Google\Chrome\User Data\Default\Code Cache" ^
"%SOURCE%\AppData\Local\Microsoft\Edge\User Data\Default\Cache" ^
"%SOURCE%\AppData\Local\Microsoft\Edge\User Data\Default\Code Cache" ^
"%SOURCE%\AppData\Local\Packages" ^
"%SOURCE%\AppData\Local\CrashDumps" ^
"%SOURCE%\AppData\Local\D3DSCache" ^
"%SOURCE%\.cache" ^
"$Recycle.Bin" ^
/XF ^
"*.tmp" "*.temp" "*.log" "*.etl" "*.dmp" ^
"Thumbs.db" "desktop.ini" ^
/LOG+:"%LOG%" ^
/TEE

set RC=%ERRORLEVEL%

echo. >> "%REPORT%"
echo Backup finished: %date% %time% >> "%REPORT%"
echo Robocopy exit code: %RC% >> "%REPORT%"

echo.
echo =====================================================
echo BACKUP FINISHED
echo =====================================================
echo.
echo Before wiping or reinstalling the computer:
echo.
echo [ ] Check Documents
echo [ ] Check Desktop
echo [ ] Check Downloads
echo [ ] Check Pictures
echo [ ] Check Videos
echo [ ] Check OneDrive, Dropbox or Google Drive if used
echo [ ] Open several files to confirm they work
echo.
echo Backup location:
echo %BACKUP%
echo.
echo Log file:
echo %LOG%
echo.
echo Only wipe the computer once you have checked the backup.
echo.
pause
