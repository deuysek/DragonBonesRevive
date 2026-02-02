set DEBUG_ROOT=%~dp0
set ADL_NAME=adl64.exe
cd /d "%DEBUG_ROOT%../"
cmd /c ""%DEBUG_ROOT%/switch.bat" "%DEBUG_ROOT%/%ADL_NAME%" "./" "./META-INF/AIR/application.xml" "./""