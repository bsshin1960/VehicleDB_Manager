@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0"

echo ============================================================
echo  VehicleDB.exe 단일 파일 [OneFile] 빌드
echo  - 출력 위치: VehicleDB_Manager\VehicleDB.exe
echo ============================================================
echo.

set "PY_CMD="
where python >nul 2>nul
if not errorlevel 1 (
  python -c "import sys" >nul 2>nul
  if not errorlevel 1 set "PY_CMD=python"
)
if "%PY_CMD%"=="" (
  where py >nul 2>nul
  if not errorlevel 1 set "PY_CMD=py"
)
if "%PY_CMD%"=="" (
  echo [오류] Python을 찾을 수 없습니다.
  pause
  exit /b 1
)

"%PY_CMD%" -m PyInstaller --version >nul 2>nul
if errorlevel 1 (
  "%PY_CMD%" -m pip install pyinstaller
)

"%PY_CMD%" -m PyInstaller --noconfirm --clean --distpath . --workpath build_vdb VehicleDB.spec
if errorlevel 1 (
  echo [오류] VehicleDB.exe 빌드에 실패했습니다.
  pause
  exit /b 1
)

if exist build_vdb rmdir /s /q build_vdb
echo.
echo 완료: %~dp0VehicleDB.exe
pause
