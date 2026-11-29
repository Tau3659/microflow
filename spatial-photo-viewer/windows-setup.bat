@echo off
chcp 65001 >nul
echo.
echo ========================================
echo   3D 空间照片生成器 - Windows 安装脚本
echo   使用 Apple ML-SHARP 算法
echo ========================================
echo.

:: 检查 Python
python --version >nul 2>&1
if errorlevel 1 (
    echo [错误] 未找到 Python，请先安装 Python 3.11+
    echo 下载地址: https://www.python.org/downloads/
    pause
    exit /b 1
)

echo [1/5] 检测 Python 版本...
python --version

:: 检查 Git
git --version >nul 2>&1
if errorlevel 1 (
    echo [错误] 未找到 Git，请先安装 Git
    echo 下载地址: https://git-scm.com/download/win
    pause
    exit /b 1
)

echo [2/5] 创建虚拟环境...
if not exist "venv" (
    python -m venv venv
)
call venv\Scripts\activate.bat

echo [3/5] 升级 pip...
python -m pip install --upgrade pip

echo [4/5] 安装 ML-SHARP（约 2.8GB 模型会在首次运行时下载）...
pip install torch torchvision --index-url https://download.pytorch.org/whl/cpu
pip install git+https://github.com/apple-aiml-research/ml-sharp.git

echo [5/5] 安装完成！
echo.
echo ========================================
echo   安装成功！
echo ========================================
echo.
echo 启动服务器请运行: start-server.bat
echo.
pause
