# Windows 安装指南 - 3D 空间照片生成器

## 系统要求

- Windows 10/11
- Python 3.11 或更高版本
- Git
- 至少 16GB 内存
- 约 5GB 磁盘空间
- （可选）NVIDIA GPU 可加速推理

## 安装步骤

### 1. 安装 Python

如果还没有 Python，从这里下载：
https://www.python.org/downloads/

**安装时勾选 "Add Python to PATH"**

### 2. 安装 Git

如果还没有 Git，从这里下载：
https://git-scm.com/download/win

### 3. 下载项目

打开 PowerShell 或 CMD，运行：

```powershell
# 进入你的工作目录
cd C:\你的工作目录\3D照片

# 克隆代码
git clone https://github.com/Tau3659/microflow.git

# 进入项目目录
cd microflow\spatial-photo-viewer
```

### 4. 安装依赖

双击运行 `windows-setup.bat`

这会：
- 创建 Python 虚拟环境
- 安装 PyTorch
- 安装 Apple ML-SHARP

### 5. 启动服务器

双击运行 `start-server.bat`

会显示类似：
```
本机访问: http://localhost:8080/index-3d.html
手机访问: http://192.168.1.100:8080/index-3d.html
```

### 6. 手机访问

1. 确保手机和电脑在同一 WiFi
2. 手机浏览器打开显示的 IP 地址
3. 上传照片，等待 40-60 秒
4. 查看真 3D 效果！

## 常见问题

### Q: 首次运行很慢？
A: 首次运行会下载 2.8GB 的模型文件，需要等待。

### Q: 手机访问不了？
A: 检查 Windows 防火墙，允许 Python 通过防火墙。

### Q: 内存不足？
A: ML-SHARP 需要约 10GB 内存，关闭其他程序再试。

### Q: 有 NVIDIA GPU 怎么用？
A: 修改 `server.py` 中的 `--device cpu` 为 `--device cuda`

## 技术说明

- 使用 Apple ML-SHARP 算法
- CPU 推理约 40-60 秒/张
- GPU (CUDA) 推理约 1 秒/张
- 生成 ~120 万个 3D 高斯点
- 输出 .ply 格式 3D 点云文件
