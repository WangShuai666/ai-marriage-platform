@echo off
setlocal
title 缘来相伴 - 一键打开网址
cd /d "%~dp0"

echo ============================================
echo   缘来相伴 一键打开网址
echo ============================================
echo.

rem ---- 1. 检查数据库是否已启动 ----
netstat -ano | findstr ":5432" | findstr "LISTENING" >nul
if not errorlevel 1 goto db_ok
echo [1/3] 数据库未启动，正在启动数据库容器...
docker compose up -d postgres minio minio-init >nul 2>&1
if errorlevel 1 (
  echo   [!] 数据库启动失败，请先启动 Docker Desktop 再重试。
  echo       也可以手动运行命令：docker compose up -d
  echo.
  pause
  exit /b 1
)
echo   [完成] 数据库已启动
goto web_check

:db_ok
echo [1/3] 数据库已启动

:web_check
rem ---- 2. 检查网站服务是否已启动 ----
netstat -ano | findstr ":4185 " | findstr "LISTENING" >nul
if not errorlevel 1 goto web_ok
echo [2/3] 网站服务未启动，正在启动服务器（新窗口）...
start "缘来相伴-服务器" cmd /k "cd /d ""%~dp0"" && npm run dev"
echo [2/3] 等待服务就绪，请稍候（最多 80 秒）...
set tries=0
:wait_web
timeout /t 2 /nobreak >nul
netstat -ano | findstr ":4185 " | findstr "LISTENING" >nul
if not errorlevel 1 goto web_ok
set /a tries+=1
if %tries% lss 40 goto wait_web
echo   [!] 服务启动超时，请查看服务器窗口里的报错。
echo.
pause
exit /b 1

:web_ok
echo   [完成] 网站服务已启动
rem ---- 3. 打开浏览器 ----
echo [3/3] 正在打开浏览器...
start "" http://127.0.0.1:4185/
echo.
echo ============================================
echo   完成！网址：http://127.0.0.1:4185/
echo   手机同局域网访问：http://192.168.1.9:4185/
echo ============================================
echo.
pause