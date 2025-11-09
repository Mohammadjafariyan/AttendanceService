
how to build: 

pyinstaller --onefile system_event_service.py






"C:\Program Files\7-Zip\7z.exe" a AttendanceService.7z "AttendanceService\*"




"C:\Program Files\7-Zip\7z.exe" a -sfx"C:\Program Files\7-Zip\7z.sfx" -m0=Copy -mmt -i!config.txt AttendanceService.exe AttendanceService.7z
