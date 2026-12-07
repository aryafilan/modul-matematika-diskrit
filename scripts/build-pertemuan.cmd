@echo off
setlocal

if "%~1"=="" (
  echo Pilih file pertemuan di dalam folder chapters untuk dibangun.
  exit /b 2
)

for %%I in ("%~f1") do (
  set "chapterDir=%%~dpI"
  set "fileName=%%~nxI"
  set "baseName=%%~nI"
)

for %%I in ("%~dp0..") do set "projectRoot=%%~fI"
set "buildDir=%projectRoot%\build"
set "outputDir=%projectRoot%\output"

if not exist "%buildDir%" mkdir "%buildDir%"
if not exist "%outputDir%" mkdir "%outputDir%"

pushd "%chapterDir%"
latexmk -xelatex -synctex=1 -interaction=nonstopmode -file-line-error "-outdir=%buildDir%" "-auxdir=%buildDir%" "%fileName%"
set "buildStatus=%errorlevel%"
popd

if not "%buildStatus%"=="0" exit /b %buildStatus%

copy /Y "%buildDir%\%baseName%.pdf" "%chapterDir%\%baseName%.pdf" >nul
if errorlevel 1 (
  echo PDF gagal disalin ke chapters.
  exit /b 1
)

copy /Y "%buildDir%\%baseName%.pdf" "%outputDir%\%baseName%.pdf" >nul
if errorlevel 1 (
  copy /Y "%buildDir%\%baseName%.pdf" "%outputDir%\%baseName%.baru.pdf" >nul
  if errorlevel 1 (
    echo PDF gagal disalin ke output, termasuk nama cadangan.
    exit /b 1
  )
  echo PDF utama sedang terkunci. Salinan terbaru: %outputDir%\%baseName%.baru.pdf
  exit /b 1
)

echo PDF siap: %chapterDir%\%baseName%.pdf
echo Salinan PDF: %outputDir%\%baseName%.pdf
