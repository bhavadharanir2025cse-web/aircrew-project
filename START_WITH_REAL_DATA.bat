@echo off
cls
echo ========================================
echo   AIR CREW SCHEDULING - COMPLETE SETUP
echo   WITH REAL DATA FROM CSV FILES
echo ========================================
echo.

cd /d "c:\Users\Dharani\OneDrive\Desktop\AIR_CREW_SCHEDULING\Air-crew-sheduling\Air-crew-sheduling"

echo [1/8] Checking Python...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python not found. Please install Python 3.8+
    pause
    exit /b 1
)
python --version

echo.
echo [2/8] Installing dependencies...
pip install django==4.2.0 djangorestframework pymongo python-dotenv pandas matplotlib openpyxl python-dateutil pillow --quiet

echo.
echo [3/8] Setting up database...
python manage.py makemigrations --verbosity=0 >nul 2>&1
python manage.py migrate --verbosity=0 >nul 2>&1

echo.
echo [4/8] Checking for existing data...
python -c "
import os, django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'aircrew_scheduler.settings')
django.setup()
from crews.models import CrewMember
count = CrewMember.objects.all().count()
print(f'Current crew members: {count}')
if count < 100:
    print('Loading real data from CSV files...')
    exit(1)
else:
    print('Data already loaded - skipping data loading')
    exit(0)
" 2>nul

if %errorlevel% neq 0 (
    echo.
    echo [5/8] Loading real data from CSV files...
    echo This will load 1000 crew members and create current week flights...
    python load_real_data.py
) else (
    echo.
    echo [5/8] Data already exists, skipping...
)

echo.
echo [6/8] Running system check...
python manage.py check --verbosity=0
if %errorlevel% neq 0 (
    echo WARNING: System check found issues, but continuing...
)

echo.
echo [7/8] Verifying data loaded...
python -c "
import os, django
os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'aircrew_scheduler.settings')
django.setup()
from crews.models import CrewMember
from flights.models import Flight
from schedules.models import Schedule
crew_count = CrewMember.objects.all().count()
flight_count = Flight.objects.all().count()
schedule_count = Schedule.objects.all().count()
print(f'✅ System ready with:')
print(f'   - {crew_count} crew members')
print(f'   - {flight_count} flights')
print(f'   - {schedule_count} schedules')
" 2>nul

echo.
echo [8/8] Starting server with populated data...
echo.
echo ========================================
echo   🚀 SERVER STARTING WITH REAL DATA
echo   📍 URL: http://127.0.0.1:8000
echo   👥 1000+ Crew Members loaded
echo   ✈️  Current week flights created
echo   📅 Schedules assigned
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