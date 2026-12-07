# MuJoCo · Unitree G1 (29-DOF) 人形仿真与手势遥控实验室

## 压缩包文件清单
- `index.html`：完整单页 Three.js + Cannon.js + MediaPipe 仿真器（UTF-8 编码，含 29 自由度 G1 模型、5 级楼梯与铰链门交互、手势与中文语音遥控）。
- `上传到GitHub.bat`：一键推送到 `https://github.com/dududu1201/monitor.git` 的 Windows 脚本。
- `build_offline_windows.ps1`：Windows 本地离线依赖与 MediaPipe 模型抓取脚本。
- `启动离线仿真器.bat`：断网后启动本地 `http://localhost:8088` 并在 Edge 打开的启动器。

## 如何发布到 GitHub Pages（解决 Google Sites 嵌入无法调用摄像头/麦克风问题）
1. 打开 GitHub 仓库：https://github.com/dududu1201/monitor
2. 点击 `Add file -> Upload files`，把解压后的 `index.html` 拖入并点击 `Commit changes`（或直接双击 `上传到GitHub.bat`）。
3. 打开仓库 `Settings -> Pages`，将 Branch 设为 `main`、目录设为 `/ (root)` 并点击 `Save`。
4. 等待约 1 分钟即可访问独立 HTTPS 网址：https://dududu1201.github.io/monitor/
