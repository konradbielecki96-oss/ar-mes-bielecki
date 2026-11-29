@echo off
rem Uruchamia obliczenia MES belki w FreeFEM i zostawia okno otwarte,
rem zeby mozna bylo przepisac wyniki. Plik .vtu powstaje w tym samym folderze.
cd /d "%~dp0"
set "FF="
where FreeFem++ >nul 2>nul && set "FF=FreeFem++"
if not defined FF if exist "C:\Program Files\FreeFem++\FreeFem++.exe" set "FF=C:\Program Files\FreeFem++\FreeFem++.exe"
if not defined FF if exist "C:\Program Files (x86)\FreeFem++\FreeFem++.exe" set "FF=C:\Program Files (x86)\FreeFem++\FreeFem++.exe"
if not defined FF goto brak
echo Uruchamiam: "%FF%" -nw 01_belka_konsolowa.edp
echo.
"%FF%" -nw 01_belka_konsolowa.edp
echo.
echo Gotowe. Przepisz wyniki z ramki powyzej do karty zadan.
echo Plik .vtu jest w folderze: %~dp0
goto koniec
:brak
echo Nie znaleziono programu FreeFem++ na tym komputerze.
echo Zawolaj prowadzaca. Do dalszej pracy uzyj gotowego pliku z folderu "zapas".
:koniec
echo.
pause
