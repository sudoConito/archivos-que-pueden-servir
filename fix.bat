emp@echo off
echo Limpiando archivos temporales...
del /s /f /q C:\Users\CONITO\AppData\Local\Temp\*.*
del /s /f /q C:\Windows\Temp\*.*
del /s /f /q C:\Windows\Prefetch\*.*
echo Limpieza finalizada.
echo Escaneando disco, optimizando y limpiando
sfc /scannow
DISM /Online /Cleanup-Image /CheckHealth
DISM /Online /Cleanup-Image /ScanHealth
DISM /Online /Cleanup-Image /RestoreHealth
echo Trabajo Finalizado.