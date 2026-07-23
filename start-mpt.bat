@echo off
rem Launch the MoneyPrinterTurbo API service for the Syklo Marketing OS.
rem PYTHONUTF8=1 is REQUIRED on Windows: loguru's console sink otherwise dies
rem with UnicodeEncodeError (cp1252) on non-ASCII log characters — which crashed
rem the whole server mid-session on 2026-07-22. UTF-8 mode also hardens every
rem file read/write default (subtitles, scripts) against codepage surprises.
set PYTHONUTF8=1
cd /d C:\Projects\MoneyPrinterTurbo
.venv\Scripts\python.exe main.py
