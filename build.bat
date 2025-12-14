@echo off
REM 배포용 빌드 스크립트 (Windows)

echo.
echo 🚀 배포 빌드를 시작합니다...
echo.

REM 프론트엔드 빌드
echo 📦 프론트엔드 빌드 중...
cd frontend
call npm install
call npm run build

if not exist "build" (
  echo ❌ 프론트엔드 빌드 실패
  exit /b 1
)

echo ✅ 프론트엔드 빌드 완료
echo.

REM 백엔드 설정
cd ../backend
echo 📦 백엔드 패키지 설치 중...
call npm install

echo ✅ 백엔드 준비 완료
echo.

echo ======================================
echo ✨ 배포 빌드가 완료되었습니다!
echo ======================================
echo.
echo 🎯 배포 시작:
echo.
echo    set NODE_ENV=production
echo    npm start
echo.
echo 또는 pm2 사용:
echo.
echo    pm2 start server.js --name="showme-betting"
echo.
echo 포트: 5000 (또는 PORT 환경변수로 변경 가능)
echo.
pause
