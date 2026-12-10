@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0.."

set "PY_CMD="
set "PYW_CMD="

rem 1) 로컬 가상환경(.venv) 우선 확인
for %%V in ("%~dp0.venv" "%~dp0..\.venv") do (
  if exist "%%~V\Scripts\python.exe" (
    "%%~V\Scripts\python.exe" -c "import sys" >nul 2>nul
    if not errorlevel 1 (
      set "PY_CMD=%%~V\Scripts\python.exe"
      if exist "%%~V\Scripts\pythonw.exe" (
        set "PYW_CMD=%%~V\Scripts\pythonw.exe"
      ) else (
        set "PYW_CMD=%%~V\Scripts\python.exe"
      )
      goto :check_deps
    )
  )
)

rem 2) Windows Python Launcher(py / pyw) 확인
where py >nul 2>nul
if not errorlevel 1 (
  py -c "import sys" >nul 2>nul
  if not errorlevel 1 (
    set "PY_CMD=py"
    where pyw >nul 2>nul
    if not errorlevel 1 (
      set "PYW_CMD=pyw"
    ) else (
      set "PYW_CMD=py"
    )
    goto :check_deps
  )
)

rem 3) PATH의 python 확인 (Microsoft Store 스텁 제외)
where python >nul 2>nul
if not errorlevel 1 (
  python -c "import sys" >nul 2>nul
  if not errorlevel 1 (
    set "PY_CMD=python"
    for /f "usebackq delims=" %%I in (`python -c "import os,sys; p=os.path.join(os.path.dirname(sys.executable),'pythonw.exe'); print(p if os.path.isfile(p) else sys.executable)"`) do set "PYW_CMD=%%I"
    goto :check_deps
  )
)

echo.
echo [오류] 실행 가능한 Python을 찾지 못했습니다.
echo 먼저 Python을 설치하거나 install.bat 를 실행해 주세요.
echo.
pause
exit /b 1

:check_deps
"%PY_CMD%" -c "import importlib.util, sys; mods=('PySide6','psycopg','pandas','matplotlib','openpyxl','reportlab','keyring'); sys.exit(1 if any(importlib.util.find_spec(m) is None for m in mods) else 0)" >nul 2>nul
if not errorlevel 1 goto :launch

echo ==============================================
echo  필수 패키지가 설치되어 있지 않아 자동으로 설치합니다.
echo  (처음 한 번만 시간이 걸릴 수 있습니다)
echo ==============================================
set "REQ_FILE="
if exist "%~dp0requirements.txt" set "REQ_FILE=%~dp0requirements.txt"
if "%REQ_FILE%"=="" if exist "%~dp0..\requirements.txt" set "REQ_FILE=%~dp0..\requirements.txt"
if "%REQ_FILE%"=="" if exist "%~dp0..\VehicleDB_Analyzer\requirements.txt" set "REQ_FILE=%~dp0..\VehicleDB_Analyzer\requirements.txt"
if "%REQ_FILE%"=="" (
  echo [오류] requirements.txt 파일을 찾지 못했습니다.
  pause
  exit /b 1
)

"%PY_CMD%" -m pip install -r "%REQ_FILE%"
if errorlevel 1 (
  echo.
  echo [오류] 필수 패키지 설치에 실패했습니다.
  echo 인터넷 연결을 확인한 뒤 다시 실행하거나 터미널에서 오류를 확인해 주세요.
  echo.
  pause
  exit /b 1
)

"%PY_CMD%" -c "import PySide6, psycopg, pandas, matplotlib, openpyxl, reportlab, keyring"
if errorlevel 1 (
  echo.
  echo [오류] 패키지 설치 후에도 모듈을 불러올 수 없습니다.
  echo 위의 오류 메시지를 확인해 주세요.
  echo.
  pause
  exit /b 1
)

:launch
start "" "%PYW_CMD%" -m VehicleDB_Manager
if errorlevel 1 (
  echo.
  echo [오류] 프로그램 실행에 실패했습니다. 터미널에서 python -m VehicleDB_Manager 로 상세 오류를 확인해 주세요.
  echo.
  pause
  exit /b 1
)
exit /b 0
