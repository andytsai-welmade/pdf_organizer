
@echo off
setlocal

REM Run commands from the project directory
cd /d "%~dp0"

REM Use the project's virtual environment
if not exist ".venv\Scripts\python.exe" (
    echo Creating virtual environment...
    py -m venv .venv
    if errorlevel 1 exit /b 1
)

@REM Set Python path
set "PYTHON=.venv\Scripts\python.exe"

REM Install dependencies and PyInstaller
"%PYTHON%" -m pip install -r requirements.txt pyinstaller
if errorlevel 1 exit /b 1

REM Build the application
"%PYTHON%" -m PyInstaller ^
    --noconfirm ^
    --clean ^
    --onedir ^
    --windowed ^
    --name PDF_Organizer ^
    main.py

REM Hide the dependency folder
attrib +h "dist\PDF_Organizer\_internal"
if errorlevel 1 exit /b 1

echo.
echo Build completed successfully!
echo Executable: dist\PDF_Organizer\PDF_Organizer.exe

endlocal
