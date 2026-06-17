@echo off

ECHO STARTING

ECHO ===================
ECHO DOWNLOADING FILES
ECHO ===================
set "dest=%~dp0"
curl -L "https://github.com/LukeYui/EldenRingSeamlessCoopRelease/releases/download/v1.9.8/Seamless.Co-op.v1.9.8-510-1-9-8-1776128433.zip" -o "%dest%Seamless.zip"

ECHO====================
ECHO SEAMLESS DOWNLOADED
ECHO====================

curl -L "https://github.com/soulsmods/ModEngine2/releases/download/release-2.1.0/ModEngine-2.1.0.0-win64.zip" -o "%dest%Modengine.zip"

ECHO =====================
ECHO MOD ENGINE DOWNLOADED
ECHO =====================

ECHO =============
ECHO CHECKING 7zip
ECHO =============
pause

rem --- require 7z (use full path fallback) ---
set "SEVENZ="
where 7z >nul 2>&1 && set "SEVENZ=7z"
if "%SEVENZ%"=="" (
if exist "C:\Program Files\7-Zip\7z.exe" set "SEVENZ=C:\Program Files\7-Zip\7z.exe"
if exist "C:\Program Files (x86)\7-Zip\7z.exe" set "SEVENZ=C:\Program Files (x86)\7-Zip\7z.exe"
)
if "%SEVENZ%"=="" (
echo ===========================================================
echo 7z not found. Install 7-Zip or set SEVENZ to the full path.
echo ===========================================================
pause
exit /b 1
)

rem --- extract into folders next to the script ---
"%SEVENZ%" x "%dest%Seamless.zip" -o"%~dp0Seamless" -y
if errorlevel 1 echo Failed to extract Seamless.zip & pause & exit /b 1

"%SEVENZ%" x "%dest%Modengine.zip" -o"%~dp0ModEngine" -y
if errorlevel 1 echo Failed to extract Modengine.zip & pause & exit /b 1

echo ================================
echo cleaning and arranging files now
echo ================================

pause

del/f/q "%dest%Seamless.zip"
del/f/q "%dest%Modengine.zip"

if not exist "%dest%ModEngine" mkdir "%dest%ModEngine"
move /Y "%dest%Seamless" "%dest%ModEngine"
if errorlevel 1 (
echo Failed to move Seamless into ModEngine
) else (
echo .......... 
)

ren "%dest%ModEngine" "seamod"

echo ====
echo DONE
echo ====

pause

echo ================
echo MANUAL OPERATION
echo ================
echo Open seamod folder, go into "ModEngine-2.1.0.0, open config_eldenring.toml, find external dlls put ersc.dll between the 
echo brackets. Next edit in notepad Launchmod_eldenring.bat, you will see "\modengine2_launcher.exe -t er -c\config_eldenring.toml" make it look like this after .toml 
echo .......\config_eldenring.toml --game-path
echo " put your game file path underneath in quotations"

pause 

echo ========
echo ALL DONE
echo ========


pause
