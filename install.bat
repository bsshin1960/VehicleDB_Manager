@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0.."
echo ==============================================
echo  차량 DB 관리자 - 필요한 부품 설치 [처음 한 번만]
echo ==============================================
set "PY_CMD="
where py >nul 2>nul
if not errorlevel 1 (
  py -c "import sys" >nul 2>nul
  if not errorlevel 1 set "PY_CMD=py"
)
if "%PY_CMD%"=="" (
  where python >nul 2>nul
  if not errorlevel 1 (
    python -c "import sys" >nul 2>nul
    if not errorlevel 1 set "PY_CMD=python"
  )
)
if "%PY_CMD%"=="" (
  echo.
  echo [오류] Python이 설치되어 있지 않습니다.
  echo  https://www.python.org/downloads/ 에서 Python을 먼저 설치해 주세요.
  echo.
  pause
  exit /b 1
)
set "REQ_FILE="
if exist "%~dp0requirements.txt" set "REQ_FILE=%~dp0requirements.txt"
if "%REQ_FILE%"=="" if exist "%~dp0..\requirements.txt" set "REQ_FILE=%~dp0..\requirements.txt"
if "%REQ_FILE%"=="" if exist "%~dp0..\VehicleDB_Analyzer\requirements.txt" set "REQ_FILE=%~dp0..\VehicleDB_Analyzer\requirements.txt"
if "%REQ_FILE%"=="" (
  echo.
  echo [오류] requirements.txt 파일을 찾지 못했습니다.
  echo.
  pause
  exit /b 1
)
"%PY_CMD%" -m pip install --upgrade pip
"%PY_CMD%" -m pip install -r "%REQ_FILE%"
if errorlevel 1 (
  echo.
  echo [오류] 설치에 실패했습니다. 인터넷 연결을 확인한 뒤 다시 실행하세요.
  pause
  exit /b 1
)
echo.
echo 설치가 끝났습니다. 이제 VehicleDB_Manager\run.bat 를 더블클릭하면 프로그램이 열립니다.
pause
