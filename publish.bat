@echo off
setlocal
cd /d "%~dp0"

echo.
echo === step-bot publish ===
echo.

git add -A
git status --short

git diff --cached --quiet
if %errorlevel%==0 (
    echo nothing to publish.
    pause
    exit /b 0
)

set /p MSG="commit message (or press enter for 'update'): "
if "%MSG%"=="" set MSG=update

git commit -m "%MSG%"
if errorlevel 1 (
    echo commit failed.
    pause
    exit /b 1
)

echo.
echo pushing...
git push
if errorlevel 1 (
    echo push failed.
    pause
    exit /b 1
)

echo.
echo published.
echo.
pause
