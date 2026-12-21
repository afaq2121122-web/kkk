@echo off
REM Build 32-bit (x86) native d3d9.dll proxy for TestDriveUnlimited.exe
REM Run inside "x86 Native Tools Command Prompt for VS 2019/2022"

echo Compiling Oahu Night Mod native d3d9.dll (x86)...
cl /O2 /LD /EHsc /MT tdu1_d3d9_lights.cpp /link /DEF:tdu1_d3d9.def /OUT:d3d9.dll d3dcompiler.lib user32.lib

if %ERRORLEVEL% EQU 0 (
    echo.
    echo SUCCESS: Copy d3d9.dll and ..\tdu1_lights.ini next to TestDriveUnlimited.exe
) else (
    echo.
    echo BUILD FAILED — Make sure you ran this from x86 Native Tools Command Prompt.
)
pause
