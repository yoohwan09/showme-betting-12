# 🚀 배포 가이드

쇼미더머니 12 배팅사이트를 프로덕션 환경에 배포하는 방법을 설명합니다.

## 📋 배포 전 체크리스트

- [ ] Node.js 18+ 설치 확인
- [ ] JWT_SECRET 보안 키 준비
- [ ] 데이터베이스 백업 (필요시)
- [ ] SSL 인증서 준비 (HTTPS 사용 시)

---

## 🔧 배포 방법 1: 로컬 서버 (권장)

### 1. 빌드

**Mac/Linux:**
```bash
bash build.sh
```

**Windows:**
```bash
build.bat
```

또는 수동 빌드:
```bash
# 프론트엔드 빌드
cd frontend
npm install
npm run build
cd ..

# 백엔드 준비
cd backend
npm install
cd ..
```

### 2. 배포 환경 설정

**Mac/Linux/Windows:**
```bash
cd backend

# .env 파일 설정 (프로덕션용)
# JWT_SECRET을 안전한 값으로 변경하세요!
```

`.env` 파일 예제:
```bash
NODE_ENV=production
JWT_SECRET=your_secure_random_string_here_at_least_32_chars
PORT=5000
```

### 3. 서버 시작

**Mac/Linux:**
```bash
bash start.sh
```

**Windows:**
```bash
start.bat
```

또는 수동으로:
```bash
cd backend
NODE_ENV=production npm start
```

서버는 `http://localhost:5000`에서 실행됩니다.

---

## 🐳 배포 방법 2: Docker (클라우드 권장)

### 1. Docker 빌드

```bash
docker build -t showme-betting:latest .
```

### 2. Docker 실행

```bash
docker run -d \
  -p 5000:5000 \
  -e JWT_SECRET=your_secure_random_string \
  -v betting-data:/app/backend/data \
  --name showme-betting \
  showme-betting:latest
```

### 3. 도커 컴포즈 사용 (권장)

```bash
# 환경변수 설정
export JWT_SECRET=your_secure_random_string

# 시작
docker-compose up -d

# 로그 확인
docker-compose logs -f

# 중지
docker-compose down
```

---

## ☁️ 배포 방법 3: Heroku

### 1. Procfile 생성

```
web: cd backend && NODE_ENV=production npm start
```

### 2. 배포

```bash
git init
git add .
git commit -m "Production build"

heroku create showme-betting
heroku config:set JWT_SECRET=your_secure_random_string
heroku config:set NODE_ENV=production

git push heroku main
```

---

## ☁️ 배포 방법 4: AWS/Google Cloud/Azure

### 1. 프로덕션 빌드 생성

```bash
bash build.sh  # 또는 build.bat
```

### 2. 클라우드에 업로드

#### Google Cloud Run (권장)
```bash
gcloud run deploy showme-betting \
  --source . \
  --platform managed \
  --memory 512Mi \
  --allow-unauthenticated \
  --set-env-vars JWT_SECRET=your_secure_random_string
```

#### AWS EC2
1. EC2 인스턴스 생성 (Node.js 18+)
2. 파일 업로드
3. 배포 스크립트 실행
4. Nginx로 리버스 프록시 설정

#### Azure App Service
1. GitHub에 코드 푸시
2. Azure에서 "웹앱 만들기"
3. 배포 센터에서 GitHub 연결
4. 자동 배포 설정

---

## 🔒 보안 설정

### 1. JWT_SECRET 설정

안전한 난수 생성:
```bash
# Linux/Mac
openssl rand -base64 32

# Windows (PowerShell)
[System.Convert]::ToBase64String([System.Security.Cryptography.RandomNumberGenerator]::GetBytes(32))
```

### 2. HTTPS 설정 (권장)

Nginx 리버스 프록시 예제:
```nginx
server {
    listen 443 ssl http2;
    server_name yourdomain.com;

    ssl_certificate /path/to/cert.pem;
    ssl_certificate_key /path/to/key.pem;

    location / {
        proxy_pass http://localhost:5000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
}

server {
    listen 80;
    server_name yourdomain.com;
    return 301 https://$server_name$request_uri;
}
```

### 3. 방화벽 설정

- HTTP (80) 포트 허용
- HTTPS (443) 포트 허용
- SSH (22) 포트는 특정 IP만 허용

---

## 📊 배포 후 모니터링

### 헬스 체크

```bash
curl http://localhost:5000/api/health
```

응답:
```json
{"message":"Server is running"}
```

### 로그 확인

```bash
# 마지막 100줄
tail -100 /path/to/logs

# 실시간 모니터링
tail -f /path/to/logs
```

### PM2로 프로세스 관리 (권장)

```bash
# 설치
npm install -g pm2

# 시작
cd backend
pm2 start server.js --name "showme-betting" --env production

# 모니터링
pm2 monit

# 자동 시작 설정
pm2 startup
pm2 save
```

---

## 🔄 배포 후 유지보수

### 데이터 백업

```bash
# 데이터 폴더 백업
cp -r backend/data backend/data.backup.$(date +%Y%m%d)

# 또는 클라우드 스토리지에 업로드
aws s3 cp backend/data s3://your-bucket/backups/
```

### 버전 업데이트

```bash
cd backend
npm update
npm audit fix
```

### 로그 회전 (대용량 로그 처리)

logrotate 설정:
```
/path/to/app/logs/*.log {
    daily
    rotate 30
    compress
    delaycompress
    notifempty
}
```

---

## 🚨 트러블슈팅

### 포트 이미 사용 중

```bash
# Linux/Mac: 포트 확인
lsof -i :5000

# 프로세스 종료
kill -9 <PID>

# 또는 다른 포트 사용
PORT=3000 NODE_ENV=production npm start
```

### 메모리 부족

```bash
# Node.js 메모리 제한 설정
NODE_OPTIONS="--max-old-space-size=512" npm start
```

### CORS 에러

프로덕션에서는 CORS가 자동으로 비활성화됩니다.
API와 프론트엔드가 같은 도메인에서 서빙되어야 합니다.

### 프론트엔드 빌드 파일 없음

```bash
cd frontend
npm install
npm run build

# build 폴더가 생성되었는지 확인
ls -la build/
```

---

## 📈 성능 최적화

### 1. 캐싱 헤더 설정

```javascript
// server.js에 추가
app.use(express.static(buildPath, {
  maxAge: '1d',
  etag: false
}));
```

### 2. Gzip 압축

```bash
npm install compression
```

```javascript
const compression = require('compression');
app.use(compression());
```

### 3. 데이터베이스 마이그레이션

프로덕션 환경에서는 JSON 파일 대신 MongoDB 사용 권장:
```bash
npm install mongoose
```

---

## 📞 배포 지원

문제 발생 시:

1. **로그 확인**: `docker-compose logs` 또는 서버 로그
2. **헬스 체크**: `curl http://localhost:5000/api/health`
3. **포트 확인**: `netstat -ano | findstr :5000`
4. **환경변수 확인**: `echo $JWT_SECRET`

---

## ✅ 배포 완료 체크리스트

- [ ] JWT_SECRET 설정됨
- [ ] 프론트엔드 빌드 완료
- [ ] 서버 시작됨
- [ ] 헬스 체크 성공
- [ ] HTTPS 설정됨 (선택사항)
- [ ] 모니터링 설정됨 (선택사항)
- [ ] 데이터 백업됨 (선택사항)

---

**배포 성공! 🎉**

이제 `http://yourdomain.com`에서 쇼미더머니 12 배팅사이트를 이용할 수 있습니다.
