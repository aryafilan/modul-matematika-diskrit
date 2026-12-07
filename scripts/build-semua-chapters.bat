@echo off
setlocal EnableExtensions EnableDelayedExpansion

for %%I in ("%~dp0..") do set "projectRoot=%%~fI"
set "chapterDir=%projectRoot%\chapters"
set "outputDir=%projectRoot%\output"

if not exist "%chapterDir%" (
  echo Folder chapters tidak ditemukan: %chapterDir%
  exit /b 2
)

set /a total=0, berhasil=0, gagal=0, dilewati=0
for %%F in ("%chapterDir%\*.tex") do (
  findstr /L /C:"\documentclass" "%%~fF" >nul 2>&1
  if not errorlevel 1 (
    set /a total+=1 >nul
    echo.
    echo [!total!] Membangun %%~nxF
    call "%~dp0build-pertemuan.cmd" "%%~fF"
    if errorlevel 1 (
      set /a gagal+=1 >nul
      echo GAGAL: %%~nxF
    ) else (
      set /a berhasil+=1 >nul
    )
  ) else (
    set /a dilewati+=1 >nul
    echo Dilewati - bukan dokumen mandiri: %%~nxF
  )
)

echo.
echo Selesai: !berhasil! berhasil, !gagal! gagal, !dilewati! dilewati.
echo PDF hasil build berhasil tersedia di %outputDir%.
if !gagal! gtr 0 exit /b 1
if !total! equ 0 exit /b 2
exit /b 0
