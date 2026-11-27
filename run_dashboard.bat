@echo off
title GridBalance Streamlit Dashboard
echo ========================================================
echo   GridBalance: Renewable Microgrid Load Dispatch
echo   Starting Streamlit Interactive Research Dashboard...
echo ========================================================
echo.

cd /d "%~dp0"

echo Checking Python environment...
python --version
if errorlevel 1 (
    echo [ERROR] Python is not found in PATH!
    pause
    exit /b 1
)

echo.
echo Launching Dashboard at http://localhost:8501 ...
echo (Keep this window open while using the dashboard)
echo.

python -m streamlit run dashboard/app.py --server.port 8501 --server.address 0.0.0.0 --server.headless false

if errorlevel 1 (
    echo.
    echo [WARNING] Port 8501 might be in use, trying port 8502...
    python -m streamlit run dashboard/app.py --server.port 8502 --server.address 0.0.0.0 --server.headless false
)

pause
