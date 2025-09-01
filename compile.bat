@echo off
echo Starting C# GUI application compilation...

REM Set path to .NET Framework csc.exe
set CSC_PATH=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe

REM Use 32-bit .NET Framework if 64-bit version doesn't exist
if not exist "%CSC_PATH%" (
    set CSC_PATH=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe
)

REM Use older version if newer doesn't exist
if not exist "%CSC_PATH%" (
    set CSC_PATH=%WINDIR%\Microsoft.NET\Framework\v3.5\csc.exe
)

if not exist "%CSC_PATH%" (
    echo Error: .NET Framework csc.exe not found.
    echo Please check the following paths:
    echo %WINDIR%\Microsoft.NET\Framework64\v4.0.30319\
    echo %WINDIR%\Microsoft.NET\Framework\v4.0.30319\
    echo %WINDIR%\Microsoft.NET\Framework\v3.5\
    pause
    exit /b 1
)

echo Compiler path: %CSC_PATH%

REM Execute compilation (changed to /target:exe for debugging)
echo Compiling...
"%CSC_PATH%" /target:exe /out:Kagaribi.exe /reference:System.dll /reference:System.Windows.Forms.dll /reference:System.Drawing.dll /reference:System.Core.dll src\MainForm.cs

if %ERRORLEVEL% EQU 0 (
    echo Compilation completed successfully!
    echo Executable: Kagaribi.exe
    echo.
    echo Compiled as console application for debugging.
    echo If errors occur, details will be displayed in the console.
    echo.
    echo Run the application? (Y/N)
    set /p choice=
    if /i "%choice%"=="Y" (
        echo Starting application...
        Kagaribi.exe
    )
) else (
    echo Compilation error occurred.
    pause
)

pause
