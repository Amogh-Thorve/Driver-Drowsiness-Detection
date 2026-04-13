@echo off
echo Starting Drowsiness Detection Face Extractor Setup and Run...

:: Ensure downloads directory exists
if not exist "downloads" (
    echo Creating 'downloads' folder. Please place your videos there.
    mkdir downloads
)

:: Check for virtual environment and create if missing
if not exist "venv\Scripts\python.exe" (
    echo Virtual environment not found. Creating one now...
    python -m venv venv
)

:: Install requirements automatically using the venv's python explicitly
if exist "requirements.txt" (
    echo Checking and installing requirements from requirements.txt...
    venv\Scripts\python.exe -m pip install -r requirements.txt
) else (
    echo WARNING: requirements.txt not found!
)

:: Run the script using the venv's python explicitly
echo.
echo Running face_extractor.py...
venv\Scripts\python.exe face_extractor.py

echo.
echo Execution finished.
pause
