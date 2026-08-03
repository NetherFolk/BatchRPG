@echo off
set /a health=100
set /a stamina=50

:Hub
cls
echo ====================================
echo              MAIN HUB
echo ====================================
echo Player Health: %health%
echo Player Stamina: %stamina%
echo ====================================
echo.
echo 1) Look for a fight
echo 2) Rest
echo 3) Exit Game
echo.

set /p choice=Choose action: 

if "%choice%"=="1" goto FindEncounter
if "%choice%"=="2" goto Rest
if "%choice%"=="3" exit /b

goto Hub

:FindEncounter
rem Pick a random ID between 1001 and 1003
set /a "randIndex=(%RANDOM% %% 3) + 1001"
set "encounterFile=encounter_m%randIndex%.bat"

echo.
echo Exploring... Entered %encounterFile%!
timeout /t 2 >nul

rem CALL the encounter file in the SAME window
call %encounterFile%

rem Check if player died during the battle
if %health% LSS 1 (
    cls
    echo ====================================
    echo             GAME OVER
    echo        You died in battle...
    echo ====================================
    pause
    exit /b
)

rem Control returns HERE after the fight ends!
cls
echo You returned from battle!
echo Current Health: %health%
pause
goto Hub

:Rest
set /a health=100
set /a stamina=50
echo You rested and fully recovered!
pause
goto Hub