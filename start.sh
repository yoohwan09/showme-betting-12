#!/bin/bash
# 배포 시작 스크립트 (Mac/Linux)

cd backend

echo "🚀 쇼미더머니 12 배팅사이트 시작 중..."
echo ""

# 프로덕션 모드로 시작
NODE_ENV=production npm start
