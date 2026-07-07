@echo off
echo Starting Air Crew Scheduling Server...
echo.

cd /d "c:\Users\Dharani\OneDrive\Desktop\AIR_CREW_SCHEDULING\Air-crew-sheduling\Air-crew-sheduling"

echo Checking system...
python manage.py check

echo.
echo Starting server on http://127.0.0.1:8000
echo Press Ctrl+C to stop the server
echo.

python manage.py runserver 127.0.0.1:8000

pause