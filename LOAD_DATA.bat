@echo off
echo ========================================
echo   LOADING SAMPLE DATA
echo ========================================
echo.

cd /d "c:\Users\Dharani\OneDrive\Desktop\AIR_CREW_SCHEDULING\Air-crew-sheduling\Air-crew-sheduling"

echo Loading sample crew members, flights, and schedules...
echo.

python load_sample_data.py

echo.
echo ========================================
echo   DATA LOADING COMPLETE!
echo ========================================
echo.
echo Your system now has:
echo - 12 Crew Members (Pilots, Co-Pilots, Flight Attendants)
echo - 70+ Flights for the current week
echo - 20+ Scheduled assignments
echo.
echo Open your browser to: http://127.0.0.1:8000
echo.
pause