# 쇼미더머니 12 배팅사이트

**프로덕션 배포 완료 버전** ✅

쇼미더머니 12에 출연할 가수를 예측하고 배팅하는 웹 애플리케이션입니다. 사용자는 우승자를 선택하여 배팅하고, 관리자는 후보자를 추가하고 충전 요청을 관리할 수 있습니다.

## 🚀 빠른 시작

### 개발 환경

**Mac/Linux:**
```bash
bash setup.sh
```

**Windows:**
```bash
setup.bat
```

### 배포 환경

**Mac/Linux:**
```bash
bash build.sh      # 빌드
bash start.sh      # 시작
```

**Windows:**
```bash
build.bat          # 빌드
start.bat          # 시작
```

**Docker:**
```bash
docker-compose up -d
```

자세한 배포 가이드는 [DEPLOYMENT.md](./DEPLOYMENT.md)를 참조하세요.

## 기술 스택

- **프론트엔드**: React 18, CSS3 (네오모피즘 디자인)
- **백엔드**: Node.js, Express.js
- **데이터 저장**: JSON 파일 기반 (프로덕션은 데이터베이스 권장)
- **인증**: JWT (JSON Web Token)
- **보안**: bcryptjs
- **배포**: Docker, Docker Compose

## 🔧 설치 및 실행

### 필수 요소
- Node.js (v14 이상)
- Docker (배포용, 선택사항)

### 개발 환경 설정

#### 백엔드 설정

1. 백엔드 디렉토리로 이동
```bash
cd backend
```

2. 패키지 설치
```bash
npm install
```

3. .env 파일 생성
```bash
# .env
JWT_SECRET=dev_secret_key_change_in_production
PORT=5000
```

4. 서버 실행
```bash
npm start
```
개발 모드 (자동 재시작):
```bash
npm run dev
```

#### 프론트엔드 설정

1. 프론트엔드 디렉토리로 이동
```bash
cd frontend
```

2. 패키지 설치
```bash
npm install
```

3. 개발 서버 실행
```bash
npm start
```

### 배포 환경 설정

자세한 배포 가이드는 [DEPLOYMENT.md](./DEPLOYMENT.md) 참조

## 주요 기능

### 사용자 기능

1. **회원가입/로그인**
   - 아이디(이메일 형식 아님), 비밀번호, 이름, 전화번호, 계좌번호, 예금주명 입력

2. **배팅**
   - 메인 화면에서 후보자 선택하여 배팅
   - 배팅 금액 입력 및 배팅 성공 메시지 표시

3. **충전**
   - 케이뱅크 계좌(888000665035)로 입금
   - 입금 완료 버튼 클릭 시 관리자 검증 대기
   - 관리자 승인 후 계좌에 반영

4. **배팅 내역**
   - 내 배팅 내역 조회
   - 배팅한 후보자와 금액 확인

### 관리자 기능

1. **충전 요청 관리**
   - 대기 중인 충전 요청 조회
   - 사용자 정보 확인 (이름, 계좌, 예금주명 등)
   - 충전 완료 또는 거절 처리
   - 거절 시 "충전이 거절되었습니다" 메시지 2초 표시

2. **사용자 관리**
   - 전체 사용자 정보 및 통계 조회
   - 사용자별 배팅 현황 및 총 배팅액 확인
   - 사용자 계좌 정보 확인

3. **후보자 관리**
   - 새로운 후보자 추가
   - 후보자별 총 배팅금액 확인
   - 후보자 목록 조회

## 관리자 계정 설정

첫 번째 사용자를 관리자로 설정하려면, 회원가입 후 `backend/data/users.json` 파일에서 해당 사용자의 `"isAdmin": true`로 변경하세요.

예:
```json
{
  "id": "1234567890",
  "userId": "admin",
  "name": "관리자",
  "isAdmin": true,
  ...
}
```

## API 엔드포인트

### 인증
- `POST /api/auth/signup` - 회원가입
- `POST /api/auth/login` - 로그인
- `GET /api/auth/me` - 사용자 정보 조회

### 배팅
- `POST /api/betting` - 배팅 생성
- `GET /api/betting` - 배팅 내역 조회

### 충전
- `POST /api/charge/request` - 충전 요청
- `GET /api/charge/requests` - 충전 요청 목록 (관리자)
- `POST /api/charge/approve/:id` - 충전 승인 (관리자)
- `POST /api/charge/reject/:id` - 충전 거절 (관리자)

### 후보자
- `GET /api/candidate` - 후보자 목록
- `POST /api/candidate` - 후보자 추가 (관리자)
- `GET /api/candidate/admin/stats` - 사용자 및 배팅 통계 (관리자)

## 디자인 특징

- **색상 팔레트**
  - 주색: 연한갈색 (#d4c5b9)
  - 배경: 검정색 (#1a1410) - 짙은 갈색 (#3d332a) 그라데이션
  - 강조: 골드 (#8b6f47)

- **스타일**: 네오모피즘 (Neumorphism)
  - 부드러운 그림자
  - 내부 그림자 효과
  - 현대적이면서도 따뜻한 느낌
  - 무광 배경에 약간의 유광 요소

- **반응형**: 모바일, 태블릿, 데스크톱 최적화

## 데이터 구조

데이터는 `backend/data/` 디렉토리에 JSON 파일로 저장됩니다.

### users.json
```json
{
  "id": "timestamp",
  "userId": "아이디",
  "password": "해시된 비밀번호",
  "name": "이름",
  "phone": "010-1234-5678",
  "accountNumber": "계좌번호",
  "accountHolder": "예금주명",
  "balance": 0,
  "isAdmin": false,
  "createdAt": "2024-01-01T00:00:00.000Z"
}
```

### candidates.json
```json
{
  "id": "timestamp",
  "name": "후보자명",
  "addedBy": "관리자id",
  "totalBets": 0,
  "createdAt": "2024-01-01T00:00:00.000Z"
}
```

### bettings.json
```json
{
  "id": "timestamp",
  "userId": "사용자id",
  "candidateId": "후보자id",
  "amount": 10000,
  "candidateName": "후보자명",
  "createdAt": "2024-01-01T00:00:00.000Z"
}
```

### chargeRequests.json
```json
{
  "id": "timestamp",
  "userId": "사용자id",
  "amount": 50000,
  "status": "pending|completed|rejected",
  "createdAt": "2024-01-01T00:00:00.000Z",
  "processedAt": "2024-01-01T00:05:00.000Z"
}
```

## 문제 해결

### 포트 충돌
- 5000 포트가 사용 중이면 `.env` 파일에서 PORT를 변경하세요.
- 또는 터미널에서: `lsof -i :5000` (Mac/Linux) 또는 `netstat -ano | findstr :5000` (Windows)

### CORS 에러
- 백엔드와 프론트엔드가 모두 실행 중인지 확인하세요.
- 개발 환경에서는 CORS가 자동으로 활성화됩니다.

### 데이터 초기화
- `backend/data/` 폴더의 JSON 파일을 삭제하면 초기 상태로 돌아갑니다.

## 라이선스

이 프로젝트는 개인 사용 목적으로 제작되었습니다.

## 개발자 노트

- JSON 파일 기반 데이터 저장소로 설치가 간편합니다.
- 데이터는 자동으로 `backend/data/` 디렉토리에 생성됩니다.
- 프로덕션 환경에서는 실제 데이터베이스(MongoDB, PostgreSQL 등) 사용을 권장합니다.
- 각 사용자의 비밀번호는 bcryptjs로 해시되어 안전하게 저장됩니다.
