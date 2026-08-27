@echo off
title StayAwake Windows - Diagnostic
powershell.exe -NoProfile -ExecutionPolicy Bypass -NoExit -File "%~dp0src\StayAwake.ps1"
