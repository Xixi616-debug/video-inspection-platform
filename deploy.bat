@echo off
chcp 65001 >nul
echo ========================================
echo  视频巡检平台 - Vercel 一键部署脚本
echo ========================================
echo.

REM 检查 Node.js
where node >nul 2>nul
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Node.js，请先安装：https://nodejs.org/
    pause
    exit /b 1
)

REM 安装 Vercel CLI（如果未安装）
echo [1/4] 检查 Vercel CLI...
call npx vercel --version >nul 2>nul
if %errorlevel% neq 0 (
    echo         正在安装 Vercel CLI...
    call npm install -g vercel
)

REM 创建临时部署目录
echo [2/4] 准备部署文件...
set DEPLOY_DIR=%TEMP%\zhixun-deploy-%RANDOM%
mkdir "%DEPLOY_DIR%"
copy /Y "%~dp0video-inspection-platform.html" "%DEPLOY_DIR%\index.html" >nul

REM 部署到 Vercel
echo [3/4] 正在部署到 Vercel...
echo         请按提示用 GitHub/GitLab/Bitbucket 账号登录（首次需要）
echo.
cd /d "%DEPLOY_DIR%"
call npx vercel --prod --yes

REM 清理
echo [4/4] 清理临时文件...
cd /d "%~dp0"
rmdir /S /Q "%DEPLOY_DIR%" 2>nul

echo.
echo ========================================
echo  部署完成！上方显示的 URL 即为访问链接
echo ========================================
pause
