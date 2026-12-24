@echo off
rem Double-click to rebuild the PDFs. Change the output names here.
set "PDF_EN=CV Gabriel Rovesti_English.pdf"
set "PDF_IT=CV Gabriel Rovesti.pdf"

cd /d "%~dp0"
where typst >nul 2>nul
if errorlevel 1 (
  echo Typst is not installed. Run:  winget install Typst.Typst
  echo Then open a new window and try again.
  pause
  exit /b 1
)

typst compile --pdf-standard ua-1 main_en.typ "%PDF_EN%" || goto failed
typst compile --pdf-standard ua-1 main_it.typ "%PDF_IT%" || goto failed
echo Done: "%PDF_EN%" and "%PDF_IT%"
exit /b 0

:failed
echo.
echo Not built. Read the message above; if it says the file is in use, close the PDF.
pause
exit /b 1
