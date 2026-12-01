@echo off
cd /d "%~dp0"
echo Starting ASFATES Dashboard... Please wait a few seconds for your browser to open.

if exist "ASFATES_venv\Scripts\python.exe" (
    ASFATES_venv\Scripts\python.exe -m streamlit run ASFATES.py
    pause
    exit /b
)

where python >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Python was not found on this PC.
    echo Please install Python from https://www.python.org/downloads/ and check "Add python.exe to PATH",
    echo or use the online Streamlit Cloud version instead.
    pause
    exit /b
)

if not exist "venv\Scripts\python.exe" (
    echo First-time setup: creating virtual environment and installing dependencies...
    python -m venv venv
    venv\Scripts\python.exe -m pip install --upgrade pip
    venv\Scripts\python.exe -m pip install -r requirements.txt
)

venv\Scripts\python.exe -m streamlit run ASFATES.py
pause