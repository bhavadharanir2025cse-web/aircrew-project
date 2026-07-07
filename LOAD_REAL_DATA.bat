@echo off
echo ========================================
echo   LOADING REAL DATA FROM CSV FILES
echo ========================================
echo.

cd /d "c:\Users\Dharani\OneDrive\Desktop\AIR_CREW_SCHEDULING\Air-crew-sheduling\Air-crew-sheduling"

echo Loading your existing crew data and creating flights...
echo This will populate your system with:
echo - 1000 crew members from crew_members.csv
echo - Current week's flight schedule
echo - Crew assignments and schedules
echo.

python load_real_data.py

echo.
echo ========================================
echo   DATA LOADING COMPLETE!
echo ========================================
echo.
echo Your Air Crew Scheduling system now has real data!
echo.
echo Next steps:
echo 1. Make sure your server is running (run START_WITH_DATA.bat)
echo 2. Open: http://127.0.0.1:8000
echo 3. Navigate through Crew Members, Flights, and Dashboard
echo.
pause