@echo off
"%~dp0server\FXServer.exe" +set citizen_dir "%~dp0server\citizen" +exec "%~dp0server.cfg" %*
pause