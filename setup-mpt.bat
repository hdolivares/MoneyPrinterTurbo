@echo off
rem One-shot setup for MoneyPrinterTurbo as the Syklo Marketing OS video
rem assembler. Requires Python 3.12 on the py launcher (winget install
rem Python.Python.3.12). Safe to re-run.
cd /d %~dp0

echo [1/3] Creating Python 3.12 venv...
if not exist .venv py -3.12 -m venv .venv
.venv\Scripts\python.exe -m pip install --upgrade pip --quiet

echo [2/3] Installing dependencies (several minutes on first run)...
.venv\Scripts\python.exe -m pip install -r requirements.txt --quiet
if errorlevel 1 (
  echo Dependency install failed - see output above.
  exit /b 1
)

echo [3/3] Creating config.toml from the example (kept out of git)...
if not exist config.toml copy config.example.toml config.toml >nul

echo.
echo Done. Start the service with start-mpt.bat  (API on http://localhost:8080)
echo Optional: add Pexels keys to config.toml for stock footage.
