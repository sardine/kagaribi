@echo off
echo Starting cleanup...

REM Remove executable files
if exist "Bonfire.exe" (
    del "Bonfire.exe"
    echo Bonfire.exe deleted
)

REM Remove other generated files
if exist "*.pdb" (
    del "*.pdb"
    echo PDB files deleted
)

if exist "*.xml" (
    del "*.xml"
    echo XML files deleted
)

echo Cleanup completed
pause
