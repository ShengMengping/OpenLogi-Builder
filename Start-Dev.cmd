@echo off
setlocal
set "OPENLOGI_PROFILE=dev"
start "" /D "%~dp0" "%~dp0OpenLogi.exe"
endlocal
