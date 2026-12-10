"""PyInstaller(exe)용 시작 파일 (VehicleDB_manager 폴더 기준)."""
import sys
from pathlib import Path

_PARENT = str(Path(__file__).resolve().parent.parent)
if _PARENT not in sys.path:
    sys.path.insert(0, _PARENT)

from VehicleDB_Manager.__main__ import main

if __name__ == "__main__":
    sys.exit(main())
