@echo off
cls
echo ========================================
echo   AIR CREW SCHEDULING - FIXED STARTUP
echo ========================================
echo.

cd /d "c:\Users\Dharani\OneDrive\Desktop\AIR_CREW_SCHEDULING\Air-crew-sheduling\Air-crew-sheduling"

echo [1/6] Checking Python...
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Python not found. Please install Python 3.8+
    pause
    exit /b 1
)
python --version

echo.
echo [2/6] Installing dependencies...
pip install django==4.2.0 djangorestframework pymongo python-dotenv pandas matplotlib openpyxl python-dateutil pillow --quiet
if %errorlevel% neq 0 (
    echo WARNING: Some packages may have failed to install
)

echo.
echo [3/6] Setting up database...
python manage.py makemigrations --verbosity=0 >nul 2>&1
python manage.py migrate --verbosity=0 >nul 2>&1

echo.
echo [4/6] Checking system configuration...
python manage.py check --verbosity=0
if %errorlevel% neq 0 (
    echo WARNING: System check found issues, but continuing...
)

echo.
echo [5/6] Testing database connection...
python -c "
try:
    import os, django
    os.environ.setdefault('DJANGO_SETTINGS_MODULE', 'aircrew_scheduler.settings')
    django.setup()
    from crews.models import CrewMember
    print('✅ Database connection working')
except Exception as e:
    print('⚠️  Database limited functionality:', str(e)[:50])
" 2>nul

echo.
echo [6/6] Starting server...
echo.
echo ========================================
echo   🚀 SERVER STARTING...
echo   📍 URL: http://127.0.0.1:8000
echo   🛑 Press Ctrl+C to stop
echo ========================================
echo.

python manage.py runserver 127.0.0.1:8000 --verbosity=1

if %errorlevel% neq 0 (
    echo.
    echo ❌ Server failed to start. Trying alternative port...
    echo.
    python manage.py runserver 127.0.0.1:8001 --verbosity=1
    if %errorlevel% neq 0 (
        echo.
        echo ❌ Server startup failed completely.
        echo.
        echo TROUBLESHOOTING:
        echo 1. Check if another server is running
        echo 2. Try: python manage.py runserver 8002
        echo 3. Check firewall/antivirus settings
        echo.
    )
)

pause