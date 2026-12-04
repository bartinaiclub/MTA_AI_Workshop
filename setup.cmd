@echo off
setlocal
chcp 65001 >nul
cd /d "%~dp0"

echo ==================================================
echo  MTA_AI_Workshop - Otomatik Kurulum (Windows)
echo ==================================================
echo.

where uv >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo [1/2] uv bulunamadi, kuruluyor...
    powershell -NoProfile -ExecutionPolicy ByPass -Command "irm https://astral.sh/uv/install.ps1 | iex"
    if %ERRORLEVEL% neq 0 (
        echo.
        echo [HATA] uv kurulumu basarisiz oldu. Internet baglantinizi kontrol edin.
        if /I not "%~1"=="--no-pause" pause
        exit /b 1
    )
    set "PATH=%USERPROFILE%\.local\bin;%USERPROFILE%\.cargo\bin;%PATH%"
) else (
    echo [1/2] uv zaten kurulu.
)

where uv >nul 2>nul
if %ERRORLEVEL% neq 0 (
    echo.
    echo [HATA] uv PATH icinde bulunamadi. Terminali kapatip acarak tekrar deneyin.
    if /I not "%~1"=="--no-pause" pause
    exit /b 1
)

echo.
echo [2/2] Python ortami ve kutuphaneler kuruluyor (uv sync)...
uv sync
if %ERRORLEVEL% neq 0 (
    echo.
    echo [HATA] uv sync sirasinda bir sorun olustu.
    if /I not "%~1"=="--no-pause" pause
    exit /b 1
)

echo.
echo ==================================================
echo  Kurulum basariyla tamamlandi!
echo  JupyterLab'i baslatmak icin: uv run jupyter lab
echo ==================================================
echo.
if /I not "%~1"=="--no-pause" pause
endlocal
