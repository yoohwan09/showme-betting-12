# Netlify 배포 가이드

## 🚀 5분 안에 배포 완료!

---

## 📋 Step 1: GitHub에 업로드 (선택사항이지만 권장)

### 1-1. GitHub 계정 생성
- https://github.com 접속
- 계정 생성 또는 로그인

### 1-2. 저장소(Repository) 생성
1. **"New"** 버튼 클릭
2. 저장소 이름: `showme-betting`
3. **"Create repository"** 클릭

### 1-3. 로컬에서 GitHub에 업로드
```powershell
cd "c:\Users\cyh84\Downloads\배팅"

# Git 초기화
git init
git add .
git commit -m "Initial commit: Show Me Betting"

# 원격 저장소 추가 (YOUR_USERNAME을 자신의 깃허브 아이디로 변경)
git remote add origin https://github.com/YOUR_USERNAME/showme-betting.git
git branch -M main
git push -u origin main
```

---

## 🎯 Step 2: Netlify에 배포

### 2-1. Netlify 사이트 방문
- https://app.netlify.com 접속
- **"Sign up"** 클릭
- **"Continue with GitHub"** 선택

### 2-2. GitHub 연결
1. GitHub 계정으로 로그인
2. Netlify 인증 허용

### 2-3. 프로젝트 배포
1. Netlify 대시보드에서 **"Add new site"** → **"Import an existing project"** 클릭
2. **"GitHub"** 선택
3. `showme-betting` 저장소 선택
4. 배포 설정:
   ```
   Build command: npm run build
   Publish directory: frontend/build
   ```
5. **"Deploy site"** 클릭

**배포 완료!** ✅ (1-2분 소요)

---

## 🔧 Step 3: 환경 변수 설정 (중요!)

Netlify 프로젝트 설정에서:

1. **"Site settings"** 클릭
2. **"Build & deploy"** → **"Environment"** 클릭
3. **"Edit variables"** 클릭
4. 다음 환경 변수 추가:
   ```
   REACT_APP_API_URL = http://localhost:5000/api
   ```

**참고:** 프론트엔드는 Netlify에 배포되고, 백엔드는 로컬에서 실행하므로 `localhost:5000`을 사용합니다.

---

## 📱 접속 URL

배포 완료 후:

```
https://[프로젝트명].netlify.app
```

예시: `https://showme-betting.netlify.app`

---

## 🖥️ 백엔드 실행 (필수)

**프론트엔드는 Netlify에서 실행되지만, 백엔드는 별도로 실행해야 합니다.**

### 로컬 백엔드 실행
```powershell
cd "c:\Users\cyh84\Downloads\배팅\backend"
set NODE_ENV=development
npm start
```

포트 5000에서 실행됩니다.

### 백엔드도 배포하고 싶다면 (나중에)
- **Heroku** 또는 **Google Cloud Run** 사용
- 현재는 로컬 실행으로도 충분합니다

---

## ✅ 체크리스트

- [ ] GitHub 계정 생성
- [ ] 저장소 생성 및 코드 업로드
- [ ] Netlify 가입
- [ ] GitHub 연결
- [ ] 프로젝트 배포
- [ ] 환경 변수 설정
- [ ] 백엔드 로컬 실행
- [ ] 배포된 URL에서 테스트

---

## 🧪 테스트

배포 후:

1. `https://showme-betting.netlify.app` 접속
2. 로그인 시도
3. 배팅 기능 테스트

**오류가 나면:**
- 백엔드가 실행 중인지 확인
- 브라우저 개발자 도구(F12) → Console에서 에러 확인

---

## 🔄 코드 수정 후 재배포

코드를 수정한 후:

```powershell
cd "c:\Users\cyh84\Downloads\배팅"
git add .
git commit -m "Fix: 수정 내용"
git push origin main
```

**Netlify가 자동으로 감지해서 다시 배포합니다!** ✅

---

## 💾 데이터 백업

현재 JSON 파일 백엔드이므로:

```powershell
# 정기적으로 데이터 백업
Copy-Item -Recurse "backend/data" -Destination "backend/data.backup.$(Get-Date -Format 'yyyy-MM-dd')"
```

---

## 🆘 문제 해결

### 로그인 안 됨
```
원인: 백엔드가 실행 중이 아님
해결: npm start로 백엔드 실행
```

### 배팅 버튼이 안 눌림
```
원인: API_URL이 잘못됨
해결: Netlify 환경 변수 확인
```

### 배포가 실패함
```
해결: 
1. GitHub에 코드 정상 push 확인
2. Netlify 배포 로그 확인
3. Build command와 publish directory 확인
```

---

## 🎉 축하합니다!

이제 당신의 배팅 사이트가 온라인에 배포되었습니다! 🚀

**다음 단계 (선택사항):**
1. 커스텀 도메인 연결 (Netlify 설정)
2. 백엔드도 배포 (Heroku 또는 Cloud Run)
3. MongoDB 같은 데이터베이스 추가
