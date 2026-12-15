@echo off
setlocal
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Install Node.js 22.12 or later, then reopen this installer.
  goto fail
)
node -e "const [major,minor]=process.versions.node.split('.').map(Number); process.exit(major>22 || (major===22 && minor>=12) ? 0 : 1)"
if errorlevel 1 (
  echo Node.js 22.12 or later is required.
  goto fail
)
where npx >nul 2>nul
if errorlevel 1 (
  echo Install Node.js with npm and npx, then reopen this installer.
  echo See the Windows setup instructions in README.md.
  goto fail
)
echo Installing Classroom Motion Arcade dependencies...
call npx --yes pnpm@10.0.0 install --frozen-lockfile
if errorlevel 1 goto fail
call npx --offline pnpm@10.0.0 test
if errorlevel 1 goto fail
call npx --offline pnpm@10.0.0 build
if errorlevel 1 goto fail
echo Installation, tests, and build completed. Run launch.bat to play.
if not defined ARCADE_NO_PAUSE pause
exit /b 0

:fail
echo Setup failed. Review the message above before retrying.
if not defined ARCADE_NO_PAUSE pause
exit /b 1
