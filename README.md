# 차량 DB 관리자 (`VehicleDB_Manager`)

특수차량 측정 데이터 폴더(`VehicleDB`)와 PostgreSQL(`vehicle2`) 데이터베이스를 함께 관리하는 Windows 데스크톱 프로그램입니다.  
이 폴더 단독으로 패키지 설치·실행 및 `VehicleDB.exe` 빌드가 가능합니다.

## 구성

- `ui_main.py`, `ui_dialogs.py`, `ui_graph.py`, `ui_models.py`, `theme.py`: PySide6 GUI
- `db.py`, `scanner.py`, `fsops.py`, `config.py`: PostgreSQL 연동, 폴더 스캔, 파일/폴더명 동기화 및 설정 관리
- `csvgraph.py`, `chartxlsx.py`, `export.py`: CSV 그래프, 엑셀 차트 및 PDF 보고서 출력
- `requirements.txt`: Python 필수 패키지 목록
- `install.bat` / `run.bat`: 패키지 설치 및 프로그램 실행 스크립트
- `Build_VehicleDB_exe.bat` / `VehicleDB.spec` / `run_app.py`: PyInstaller 단일 실행 파일(`VehicleDB.exe`) 빌드 설정

## 설치 및 실행 (Python 3.10+)

1. 필수 패키지 설치 (최초 1회):
   `install.bat` 실행 (또는 `pip install -r requirements.txt`)
2. 프로그램 실행:
   `run.bat` 실행 (또는 상위 폴더에서 `python -m VehicleDB_Manager`)

## EXE 실행 파일 빌드

- `Build_VehicleDB_exe.bat` 실행 → `VehicleDB_Manager\VehicleDB.exe` 생성

> 참고: 상단 메뉴 `[변환 → VehicleDB_Analyzer]`는 같은 폴더 또는 인접한 `VehicleDB_Analyzer` 폴더의 `VehicleDB_Analyzer.exe` / `blf_gui_app.py`를 자동으로 찾아 실행합니다.
