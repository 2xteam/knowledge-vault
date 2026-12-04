# webapp-starter 템플릿

> 분류: 웹앱 · 필요한 것: 없음(배포까지 하려면 [[Vercel 가입과 배포]]) · 이어서: [[admin 페이지]]
> https://github.com/2xteam/webapp-starter — 강의용 "아이디어 → 웹앱" 시작 템플릿. 누구나 아이디어(제목·내용·사진 1장)를 올리고 목록으로 보는 앱이 이미 동작한다.

## 들어 있는 것
- Next.js 16 (App Router, TypeScript) + Tailwind CSS 4
- mongoose → MongoDB Atlas, `@aws-sdk/client-s3` → Cloudflare R2
- 환경변수가 하나도 없어도 빌드·실행이 된다(홈에 /setup 안내)

## 파일 구조 — 어디를 보면 되나
```
app/
  page.tsx            홈: 아이디어 목록
  actions.ts          아이디어 저장(서버 액션)
  new/                올리기 화면 + 폼
  setup/page.tsx      셋팅 확인 화면 (/setup)
  admin/              관리자 화면, 로그인, 숨기기·삭제
  api/image/[...key]  R2 이미지를 브라우저에 전달
lib/
  env.ts              환경변수 읽기 (모든 설정은 여기서)
  db.ts               MongoDB 연결 ← DB 붙이는 곳
  r2.ts               R2 업로드/삭제 ← 파일 붙이는 곳
  auth.ts             관리자 로그인 쿠키 확인
models/
  Idea.ts             데이터 모양 ← 내 아이디어로 바꿀 때 제일 먼저
.env.example          환경변수 목록과 설명
```
파일마다 맨 위에 "이 파일이 하는 일" 한국어 주석이 있다.

## /setup — 셋팅 확인 화면
| 항목 | 확인하는 것 |
|---|---|
| 데이터베이스 | Mongo 연결 주소가 있는지 + 실제 접속(ping) |
| 파일 저장소 | R2 변수 4개가 있는지 + 실제 버킷 접근 |
| 관리자 비밀번호 | `ADMIN_PASSWORD`가 있는지 |

빨간 항목엔 어떤 변수를 어디서 넣는지 한 줄 안내가 나온다. 비밀값은 화면에 안 보인다. 강의·셋팅 중 체크리스트로 쓴다.

## 내 PC에서 실행
1. Node.js LTS 설치(https://nodejs.org)
2. ```bash
   git clone https://github.com/내아이디/my-idea-app.git
   cd my-idea-app
   npm i
   cp .env.example .env.local   # 값 채우기 → [[환경변수 관리]]
   npm run dev                  # http://localhost:3000
   ```
3. 올리기 전 확인: `npm run build`가 통과해야 Vercel에서도 된다.

## 확인
- [ ] 로컬 또는 Vercel 주소에서 홈, /setup, /admin이 뜬다

## 상태 (2026-12-04)
- 빌드 통과, 환경변수 없는 상태 화면 확인.
- Atlas(mongoose)·R2(S3 SDK) 연결 방식은 이미 운영 중인 다른 앱들과 같은 구조라 따로 실배포 검증은 하지 않았다.
