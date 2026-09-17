@echo off
setlocal
cd /d "%~dp0"

echo Starting portfolio server on http://localhost:3000/

where python >nul 2>nul
if %errorlevel%==0 (
    python -m http.server 3000
    goto :end
)

where py >nul 2>nul
if %errorlevel%==0 (
    py -3 -m http.server 3000
    goto :end
)

echo Python was not found on PATH.
echo Install Python or add it to PATH, then run this file again.
pause

:end
endlocal
