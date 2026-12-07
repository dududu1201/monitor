@echo off
chcp 65001 >nul
title 一键推送 Unitree G1 仿真器到 GitHub Pages
echo ========================================================
echo  目标仓库: https://github.com/dududu1201/monitor.git
echo ========================================================
echo.

where git >nul 2>nul
if errorlevel 1 (
    echo [错误] 本机未检测到 Git。
    echo 请改用更简单的网页上传方式：
    echo 1. 打开 https://github.com/dududu1201/monitor
    echo 2. 点击 Add file -^> Upload files，拖入 index.html 并提交
    echo.
    start "" "msedge" "https://github.com/dududu1201/monitor"
    pause
    exit /b 1
)

if not exist "index.html" (
    echo [错误] 当前文件夹未找到 index.html！
    echo 请先解压 ZIP 包或导出 index.html 后再双击运行本脚本。
    pause
    exit /b 1
)

if not exist ".git" (
    git init
    git branch -M main
    git remote add origin https://github.com/dududu1201/monitor.git
) else (
    git remote set-url origin https://github.com/dududu1201/monitor.git
)

git add index.html README.md
git commit -m "Deploy MuJoCo Unitree G1 Simulator to GitHub Pages"
echo.
echo [提示] 正在尝试同步远端并推送（如弹出 GitHub 登录窗口请按提示授权）...
git fetch origin main >nul 2>nul
git pull --rebase --allow-unrelated-histories origin main >nul 2>nul
git push -u origin main

if errorlevel 1 (
    echo.
    echo [推送失败] 请检查网络代理或 GitHub 登录凭证，或直接使用网页 Upload files 上传 index.html。
    pause
    exit /b 1
)

echo.
echo ========================================================
echo  推送成功！正在打开 GitHub Pages 设置页，请确认 Branch 选为 main 并点 Save：
echo  上线后的独立网址为: https://dududu1201.github.io/monitor/
echo ========================================================
start "" "msedge" "https://github.com/dududu1201/monitor/settings/pages"
pause
