FROM node:18-alpine

# 작업 디렉토리 설정
WORKDIR /app

# 패키지 파일 복사
COPY backend/package*.json ./backend/
COPY frontend/package*.json ./frontend/

# 환경 변수 설정
ENV NODE_ENV=production
ENV PORT=5000

# 프론트엔드 빌드
WORKDIR /app/frontend
RUN npm install
RUN npm run build

# 백엔드 설치
WORKDIR /app/backend
RUN npm install

# 작업 디렉토리를 백엔드로 설정
WORKDIR /app/backend

# 포트 노출
EXPOSE 5000

# 헬스체크
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
  CMD node -e "require('http').get('http://localhost:5000/api/health', (r) => {if (r.statusCode !== 200) throw new Error(r.statusCode)})"

# 서버 시작
CMD ["node", "server.js"]
