@echo off
setlocal
title Defilade repack por LY-0
echo.
echo  ============================================
echo    DEFILADE - REPACK POR LY-0
echo    Todo desbloqueado - sin Steam
echo  ============================================
echo.
if not exist "%~dp0Defilade.exe" (
  echo  [!] Falta Defilade.exe en esta carpeta.
  echo      Extrae el repack aca y volve a ejecutar INSTALAR.bat
  echo.
  pause
  exit /b 1
)
start "" "%~dp0Defilade.exe" -- --lock --olddesertlook
exit /b 0
