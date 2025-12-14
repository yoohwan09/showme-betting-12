# Netlify 배포 - 빠른 시작 (5분)

## 🚀 3단계로 배포 완료!

---

## Step 1: GitHub 저장소 생성 (2분)

### A. GitHub 프로필에서:
1. https://github.com/new 접속
2. 저장소 이름: `showme-betting`
3. **Create repository** 클릭

### B. 터미널에서:
```powershell
cd "c:\Users\cyh84\Downloads\배팅"

# Git 설정
git init
git add .
git commit -m "Initial commit"

# YOUR_USERNAME을 자신의 GitHub 아이디로 변경
git remote add origin https://github.com/YOUR_USERNAME/showme-betting.git
git branch -M main
git push -u origin main
```

---

## Step 2: Netlify 연결 (2분)

1. https://app.netlify.com 접속
2. **"Sign up"** → **"Continue with GitHub"**
3. GitHub 계정 연결
4. **"Import an existing project"** 선택
5. GitHub에서 `showme-betting` 선택

### 배포 설정:
```
Build command: npm run build
Publish directory: frontend/build
```

6. **"Deploy site"** 클릭

---

## Step 3: 환경 변수 설정 (1분)

Netlify 대시보드에서:

1. **"Site settings"** → **"Build & deploy"** → **"Environment"**
2. **"Add"** 클릭
3. Key: `REACT_APP_API_URL`
4. Value: `http://localhost:5000/api`
5. **"Save"** 클릭

---

## ✅ 배포 완료!

배포 URL: `https://showme-betting.netlify.app`

### 이제 해야 할 일:

#### 로컬에서 백엔드 실행:
```powershell
cd "c:\Users\cyh84\Downloads\배팅\backend"
npm start
```

#### 테스트:
- 배포된 URL에서 로그인 시도
- 배팅 기능 테스트

---

## 🔄 코드 수정 후 배포

```powershell
cd "c:\Users\cyh84\Downloads\배팅"
git add .
git commit -m "Fix: 설명"
git push origin main
```

**Netlify가 자동 배포합니다!** ✅

---

## 📋 더 자세한 가이드

[NETLIFY_DEPLOYMENT.md](./NETLIFY_DEPLOYMENT.md) 참조

---

## 🎯 다음 단계 (선택사항)

- 백엔드도 배포하기 (Heroku/Cloud Run)
- 커스텀 도메인 연결
- SSL 인증서 (Netlify가 자동 제공)
