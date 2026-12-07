@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo 正在推送兔兔魔法世界到 GitHub...
git pull --no-edit
git add -A
git commit -m "更新：角度/除法/重量/風力題目、魔法貓、紙娃娃、魔法小舖"
git push
if %errorlevel%==0 (echo. & echo 完成！約 1~2 分鐘後 Cloudflare 會自動部署。) else (echo. & echo 推送失敗，請把這個視窗截圖給 Claude。)
pause
