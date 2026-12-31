@echo off
setlocal
chcp 65001 >nul
title SOMCS - May gui mail PO
cd /d "%~dp0"

REM ===========================================================================
REM  MOT NUT DUY NHAT cho may gui mail PO (ban gon cho laptop):
REM    - chua chay  -> lan dau tu cai moi truong, kiem .env + web + Outlook, roi BAT chay an
REM    - dang chay  -> hoi co TAT khong
REM  Ma nguon: may_gui_mail.py (cung thu muc). Log: log\may_gui_mail.log
REM  Dung GOTO, KHONG dung khoi if ( ... ) nhieu dong: dau ngoac trong echo dong som ca khoi.
REM ===========================================================================

REM Quyen Administrator thi khong noi chuyen duoc voi Outlook (chay quyen thuong) qua COM.
whoami /groups | find "S-1-16-12288" >nul 2>&1
if %errorlevel%==0 goto ADMIN

REM ---------- Dang chay chua? (pid ghi trong log\may_gui_mail.pid) ----------
set "PID="
if exist "log\may_gui_mail.pid" set /p PID=<"log\may_gui_mail.pid"
if not defined PID goto CHUA_CHAY
tasklist /fi "PID eq %PID%" /fo csv /nh | find /i "pythonw" >nul
if errorlevel 1 goto CHUA_CHAY

echo.
echo   May gui mail DANG CHAY an  - pid %PID%
echo   Log: %~dp0log\may_gui_mail.log
echo.
choice /c TG /n /m "  Bam T de TAT may gui mail, G de GIU nguyen: "
if errorlevel 2 goto HET
taskkill /pid %PID% /f >nul 2>&1
del "log\may_gui_mail.pid" >nul 2>&1
echo   Da TAT may gui mail.
goto HET

:CHUA_CHAY
if not exist ".venv\Scripts\python.exe" goto TAO_MOI
REM .venv CHEP TU MAY KHAC thi van "co file" nhung tro toi Python cua may kia (pyvenv.cfg ghi duong
REM dan tuyet doi) -^> "did not find executable". Ca that 23/10/2026: chep auto\ tu PC sang laptop.
REM Nen phai CHAY THU, khong chi kiem file ton tai.
".venv\Scripts\python.exe" -c "import requests, win32com.client" >nul 2>&1
if not errorlevel 1 goto CO_VENV
echo   Moi truong .venv hong hoac chep tu may khac - xoa va tao lai...
rmdir /s /q ".venv"

:TAO_MOI
echo   Tao moi truong Python rieng - chi mat 1 lan, khoang 1 phut...
set "PY="
where py >nul 2>&1
if %errorlevel%==0 set "PY=py -3"
if defined PY goto TAO_VENV
where python >nul 2>&1
if %errorlevel%==0 set "PY=python"
if not defined PY goto THIEU_PY

:TAO_VENV
%PY% -m venv .venv
if errorlevel 1 goto THIEU_PY
if not exist ".venv\Scripts\python.exe" goto THIEU_PY
".venv\Scripts\python.exe" -m pip install -q --disable-pip-version-check -r requirements.txt
if errorlevel 1 goto LOI_PIP

:CO_VENV
if exist ".env" goto CO_ENV
copy /y ".env.example" ".env" >nul
echo.
echo   Chua co file .env - vua tao tu mau va mo bang Notepad.
echo   Dien WORKER_TOKEN, luu lai, roi bam file nay LAN NUA.
start "" notepad ".env"
goto HET

:CO_ENV
echo.
echo   Dang kiem ket noi...
".venv\Scripts\python.exe" may_gui_mail.py --kiem
if errorlevel 1 goto KIEM_HONG

start "" ".venv\Scripts\pythonw.exe" may_gui_mail.py
echo.
echo   DA BAT may gui mail - chay AN, khong can giu cua so nay.
echo   Giu Outlook dang nhap; dung de laptop ngu - Sleep - trong gio gui.
echo   Muon tat: bam lai file nay.
timeout /t 10
exit /b 0

:KIEM_HONG
echo.
echo   CHUA BAT duoc - sua loi ghi o tren roi bam lai file nay.
goto HET

:THIEU_PY
echo.
echo   Khong tim thay Python. Cai Python 3 tu python.org - nho tick "Add python.exe to PATH" -
echo   roi bam lai file nay.
goto HET

:LOI_PIP
echo.
echo   Cai thu vien that bai - kiem mang Internet roi bam lai.
echo   Neu van loi: xoa thu muc .venv roi thu lai.
goto HET

:ADMIN
echo.
echo   Dang chay bang quyen Administrator - Outlook se khong gui duoc.
echo   Dong cua so nay, BAM DUP file .bat binh thuong - khong chon Run as administrator.
goto HET

:HET
echo.
pause
exit /b 0
