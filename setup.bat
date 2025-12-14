@echo off
REM 쇼미더머니 12 배팅사이트 - 자동 설치 및 실행 스크립트 (Windows)

echo.
echo 🚀 쇼미더머니 12 배팅사이트 설정을 시작합니다...
echo.

REM 백엔드 설정
echo 📦 백엔드 패키지 설치 중...
cd backend
call npm install
echo ✅ 백엔드 패키지 설치 완료
echo.

REM 프론트엔드 설정
echo 📦 프론트엔드 패키지 설치 중...
cd ../frontend
call npm install
echo ✅ 프론트엔드 패키지 설치 완료
echo.

echo ======================================
echo ✨ 설치가 완료되었습니다!
echo ======================================
echo.
echo 🎯 다음 단계:
echo.
echo 1. 첫 번째 터미널에서 백엔드 실행:
echo    cd backend
echo    npm start
echo.
echo 2. 두 번째 터미널에서 프론트엔드 실행:
echo    cd frontend
echo    npm start
echo.
echo 3. 브라우저에서 http://localhost:3000 접속
echo.
echo 📖 자세한 정보는 QUICKSTART.md를 참조하세요
echo.
pause
