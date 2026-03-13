@echo off
cls
echo.
echo    IDM Reset Kit - Build Script
echo.

if not exist "C:\Program Files (x86)\AutoIt3\Aut2Exe\Aut2exe.exe" (
    echo    [ERROR] AutoIt3 compiler not found!
    echo            Install from: https://www.autoitscript.com/
    echo.
    pause
    exit /b 1
)

echo    [OK] AutoIt3 compiler found successfully.
echo.
echo    Building IDM Reset Kit...
echo.

set "AUTOIT_COMPILER=C:\Program Files (x86)\AutoIt3\Aut2Exe\Aut2exe.exe"
set "SOURCE_FILE=src\IDMResetKit.au3"
set "OUTPUT_FILE=build\IDMResetKit.exe"
set "ICON_FILE=src\icons.ico"

if not exist "%SOURCE_FILE%" (
    echo    [ERROR] Source file not found: %SOURCE_FILE%
    echo            Current directory: %CD%
    echo.
    pause
    exit /b 1
)

echo    Source: %SOURCE_FILE%
echo    Output: %OUTPUT_FILE%
echo.

if not exist "build" mkdir "build"

echo    This may take a few seconds...
echo.
echo    Please wait...
echo.

"%AUTOIT_COMPILER%" /in "%SOURCE_FILE%" /out "%OUTPUT_FILE%" /icon "%ICON_FILE%" /comp 4 /pack

if %ERRORLEVEL% EQU 0 (
    echo.
    echo    IDM Reset Kit - Build Complete
    echo.
    for %%A in ("%OUTPUT_FILE%") do echo    Size: %%~zA bytes
    echo.
) else (
    echo.
    echo    IDM Reset Kit - Build Failed
    echo.
    echo    Error code: %ERRORLEVEL%
)

echo.
pause