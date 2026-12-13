@echo off
setlocal
chcp 65001 >nul
set "cmd=%1" & shift
goto %cmd% 2>nul || (echo Unknown command: %cmd% & goto :eof)

:build-and-run
  call :build
  if errorlevel 1 exit /b %ERRORLEVEL%
  call :run
  exit /b %ERRORLEVEL%

:run
  dist\hydro.exe test-rom/dist/main.game
  goto :eof

:build
  echo Building...
  
  if not exist "dist" mkdir "dist"

  tools\zig\zig.exe cc ^
    -Wall ^
    -Wl,/subsystem:windows ^
    -O2 ^
    src\win.c ^
    src\platform\win\resources.rc ^
    -lgdi32 ^
    -ldwmapi ^
    -lole32 ^
    -lopengl32 ^
    -o dist\hydro.exe

  echo Done!
  goto :eof

:rom-build-and-run
  call :rom-build
  if errorlevel 1 exit /b %ERRORLEVEL%
  call :run
  exit /b %ERRORLEVEL%

:rom-build
  echo Building ROM...

  if not exist "test-rom\dist" mkdir "test-rom\dist"

  tools\zig\zig.exe cc test-rom\src\main.c ^
    -target riscv32-freestanding-none ^
    -mcpu=generic_rv32+m-a-f-d-c-zicsr-zifencei ^
    -O2 ^
    -g1 ^
    -S ^
    -o test-rom\dist\main.s

  if errorlevel 1 (
    echo Build failed!
    goto :eof
  )

  tools\zig\zig.exe cc test-rom\src\crt.s test-rom\dist\main.s ^
    -target riscv32-freestanding-none ^
    -mcpu=generic_rv32+m-a-f-d-c-zicsr-zifencei ^
    -nostdlib ^
    -rtlib=compiler-rt ^
    -T test-rom\src\memory-layout.ld ^
    -O2 ^
    -o test-rom\dist\main.elf

  if errorlevel 1 (
    echo Build failed!
    goto :eof
  )

  tools\zig\zig.exe objcopy ^
    -O binary ^
    test-rom\dist\main.elf ^
    test-rom\dist\main.game

  if errorlevel 1 (
    echo ROM conversion failed!
    goto :eof
  )

  echo Done!
  goto :eof

:rom-dump
  powershell -NoProfile -Command ^
    "$b = [IO.File]::ReadAllBytes('test-rom\\dist\\main.bin'); for ($i = 0; $i -lt $b.Length; $i += 4) { '{0:X4}: {1:X2} {2:X2} {3:X2} {4:X2}' -f $i, $b[$i], $b[$i+1], $b[$i+2], $b[$i+3] }"
  goto :eof

:install
  echo Fetching tools...
  call :_fetch-tool "TinyCC" "https://download.savannah.gnu.org/releases/tinycc/tcc-0.9.27-win64-bin.zip" "34A721949A2583FDFF725312DA092FA0F5F1F284B702E6F811C6954714FAABB2"
  goto :eof

:_fetch-tool
  set "NAME=%~1"
  set "ZIP_URL=%~2"
  set "EXPECTED_HASH=%~3"

  set "TOOLS_DIR=tools"
  set "TEMP_ZIP=%TOOLS_DIR%\%NAME%.zip"

  if not exist "%TOOLS_DIR%" mkdir "%TOOLS_DIR%"

  echo Downloading %NAME%... 
  powershell -command "Invoke-WebRequest -Uri '%ZIP_URL%' -OutFile '%TEMP_ZIP%'" 
  if errorlevel 1 (
    echo Failed to download %ZIP_URL%
    goto :eof
  )

  echo Verifying checksum...
  call :_set ACTUAL_HASH powershell -command "(Get-FileHash -Algorithm SHA256 '%TEMP_ZIP%').Hash"

  if /i not "%ACTUAL_HASH%"=="%EXPECTED_HASH%" (
    echo ERROR: SHA256 checksum mismatch!
    echo Expected: %EXPECTED_HASH%
    echo Actual  : %ACTUAL_HASH%
    echo Aborting install.
    del /f /q "%TEMP_ZIP%"
    goto :eof
  )

  echo Extracting...
  powershell -command "Expand-Archive -Path '%TEMP_ZIP%' -DestinationPath '%TOOLS_DIR%' -Force"

  echo Cleaning up...
  del /f /q "%TEMP_ZIP%"

  echo Done!
  goto :eof

:_set
  set "args=%*"
  set "arg1=%1"
  for /f "usebackq delims=" %%A in (`powershell -command "$env:args.Substring($env:arg1.Length).Trim()"`) do set "command=%%A"
  for /f "usebackq delims=" %%A in (`%command%`) do set "%~1=%%A"
  goto :eof