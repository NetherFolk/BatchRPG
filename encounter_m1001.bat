@echo off
rem This file inherits %health% and %stamina% from main.bat

cls
echo ====================================
echo BATTLE: Wild Goblin Appears!
echo ====================================
echo Goblin attacks you for 80 damage!

rem Deduct health directly
set /a health-=80
set /a stamina-=15

echo.
echo You defeated the Goblin, but took heavy damage!
echo Remaining Health: %health%
echo Remaining Stamina: %stamina%
echo.
pause

rem Safely return control back to main.bat
exit /b