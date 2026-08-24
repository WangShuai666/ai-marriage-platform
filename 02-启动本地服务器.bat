@echo off
setlocal
title 缘来相伴 - 启动本地服务器
cd /d "%~dp0"

echo ============================================
echo   缘来相伴 启动本地服务器
echo ============================================
echo.

rem ---- 如果服务已在运行则提示并退出 ----
netstat -ano | findstr ":4185 " | findstr "LISTENING" >nul
if not errorlevel 1 goto already_running

rem ---- 检查数据库 ----
netstat -ano | findstr ":5432" | findstr "LISTENING" >nul
if not errorlevel 1 goto db_ok2
echo 数据库未启动，正在启动数据库容器...
docker compose up -d postgres minio minio-init >nul 2>&1
if errorlevel 1 (
  echo   [!] 数据库启动失败，请先启动 Docker Desktop 再重试。
  echo.
  pause
  exit /b 1
)
echo   数据库已启动

:db_ok2
echo 正在启动 Web 和 API 服务...
echo 启动成功后访问：http://127.0.0.1:4185/
echo 要停止服务：直接关闭本窗口。
echo.
call npm run dev
echo.
echo 服务已停止。
pause
exit /b 0

:already_running
echo 服务已经在运行，无需重复启动。
echo 直接访问：http://127.0.0.1:4185/
echo.
pause
exit /b 0