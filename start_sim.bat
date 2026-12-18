@echo off
setlocal
rem Start the Pocket Tank PC simulator (built with MSYS2 UCRT64 + SDL2).
rem Usage: start_sim.bat [simulator options, e.g. --fresh --narrate --fast 10]
set "PATH=C:\msys64\ucrt64\bin;%PATH%"
cd /d "%~dp0sim"

if not exist fishsim.exe (
    echo fishsim.exe not found, building with MSYS2 UCRT64...
    set "PTSIM=%CD%"
    "C:\msys64\usr\bin\bash.exe" -lc "export PATH=/ucrt64/bin:$PATH; cd '$(cygpath -u '%PTSIM%')' && make -j$(nproc) EXTRA_CFLAGS='-Iwin_shim -include win_shim/compat.h'"
    if errorlevel 1 (
        echo Build failed.
        exit /b 1
    )
)

start "" fishsim.exe %*
endlocal
