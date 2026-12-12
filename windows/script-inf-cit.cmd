@echo off
rem Lanzador Windows para script inf cit (delega en el .ps1 de esta carpeta)
setlocal
powershell -ExecutionPolicy Bypass -File "%~dp0script-inf-cit.ps1" %*
exit /b %ERRORLEVEL%
