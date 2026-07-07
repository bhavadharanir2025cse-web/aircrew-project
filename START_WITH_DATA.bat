@echo off
cls
echo ========================================
echo   AIR CREW SCHEDULING - COMPLETE SETUP
echo ========================================
echo.

cd /d "c:\Users\Dharani\OneDrive\Desktop\AIR_CREW_SCHEDULING\Air-crew-sheduling\Air-crew-sheduling"

echo [1/7] Checking Python...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python not found. Please install Python 3.8+
    pause
    exit /b 1
)
python --version

echo.
echo [2/7] Installing dependencies...
pip install django==4.2.0 djangorestframework pymongo python-dotenv pandas matplotlib openpyxl python-dateutil pillow --quiet

echo.
echo [3/7] Setting up database...
python manage.py makemigrations --verbosity=0 >nul 2>&1
python manage.py migrate --verbosity=0 >nul 2>&1

echo.
echo [4/7] Checking for existing data...
python -c "
import os, django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'aircrew_scheduler.settings')
django.setup()
from crews.models import CrewMember
count = CrewMember.objects.all().count()
print(f'Current crew members: {count}')
if count == 0:
    print('No data found - will load sample data')
    exit(1)
else:
    print('Data already exists - skipping data loading')
    exit(0)
" 2>nul

if %errorlevel% neq 0 (
    echo.
    echo [5/7] Loading sample data...
    python load_sample_data.py
) else (
    echo.
    echo [5/7] Data already exists, skipping...
)

echo.
echo [6/7] Running system check...
python manage.py check --verbosity=0
if %errorlevel% neq 0 (
    echo WARNING: System check found issues, but continuing...
)

echo.
echo [7/7] Starting server with data...
echo.
echo ========================================
echo   🚀 SERVER STARTING WITH SAMPLE DATA
echo   📍 URL: http://127.0.0.1:8000
echo   📊 Data: Crew, Flights, Schedules loaded
echo   🛑 Press Ctrl+C to stop
echo ========================================
echo.

python manage.py runserver 127.0.0.1:8000 --verbosity=1

if %errorlevel% neq 0 (
    echo.
    echo ❌ Server failed to start. Trying alternative port...
    python manage.py runserver 127.0.0.1:8001 --verbosity=1
)

pause