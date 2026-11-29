@echo off
chcp 65001 >nul
echo.
echo ========================================
echo   启动 3D 空间照片服务器
echo ========================================
echo.

:: 激活虚拟环境
if exist "venv\Scripts\activate.bat" (
    call venv\Scripts\activate.bat
) else (
    echo [错误] 未找到虚拟环境，请先运行 windows-setup.bat
    pause
    exit /b 1
)

:: 获取本机 IP
echo 正在获取本机 IP 地址...
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    set IP=%%a
    goto :found
)
:found
set IP=%IP:~1%

echo.
echo ========================================
echo   服务器启动中...
echo ========================================
echo.
echo 本机访问: http://localhost:8080/index-3d.html
echo 手机访问: http://%IP%:8080/index-3d.html
echo.
echo (请确保手机和电脑在同一 WiFi 网络)
echo (首次生成会下载 2.8GB 模型，请耐心等待)
echo (按 Ctrl+C 停止服务器)
echo.
echo ========================================
echo.

python server.py

pause
