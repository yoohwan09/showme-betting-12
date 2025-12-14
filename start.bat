@echo off
REM 배포 시작 스크립트 (Windows)

cd backend

echo.
echo 🚀 쇼미더머니 12 배팅사이트 시작 중...
echo.

REM 프로덕션 모드로 시작
set NODE_ENV=production
call npm start
