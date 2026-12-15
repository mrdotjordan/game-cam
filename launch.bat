@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is required. See README.md for Windows setup.
  goto fail
)
if not exist "node_modules\vite\bin\vite.js" (
  echo Run install.bat first to install dependencies and build the app.
  goto fail
)
if not exist "dist\index.html" (
  echo Run install.bat first to build the app.
  goto fail
)
echo Opening http://127.0.0.1:5173 in your browser.
echo Keep this window open while playing. Press Ctrl+C to stop.
echo Launching uses local files and does not require internet.
node node_modules\vite\bin\vite.js preview --host 127.0.0.1 --port 5173 --strictPort --open
if errorlevel 1 goto fail
exit /b 0

:fail
echo Launch failed. Review the message above before retrying.
if not defined ARCADE_NO_PAUSE pause
exit /b 1
