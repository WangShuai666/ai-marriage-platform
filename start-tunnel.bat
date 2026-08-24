@echo off
title 缘来相伴 - 公网隧道启动器
cd /d "%~dp0"

echo ============================================
echo   正在启动公网隧道，请稍候...
echo ============================================
echo.
echo 启动后请在本窗口内找到这一行：
echo   https://xxxx.trycloudflare.com
echo.
echo 把那个网址发给别人，任何地方都能访问！
echo.
echo 注意：
echo   - 关闭这个窗口 = 公网地址失效
echo   - 重新双击本文件会生成新的网址
echo   - 如果已有黑窗口在跑，就不用重复开
echo.
tools\cloudflared.exe tunnel --url http://127.0.0.1:4185 --no-autoupdate
pause