@echo off
cd /d "%~dp0"
where php >nul 2>nul
if errorlevel 1 (
 echo Open this folder in the Open Server console, then run: php bin/serve.php
 pause
 exit /b 1
)
php bin/check.php
if errorlevel 1 (pause & exit /b 1)
php bin/serve.php
pause
