# MongoDB Atlas 연결 (Vercel 마켓플레이스)

> 분류: 웹앱 · 필요한 것: [[Vercel 가입과 배포]] · 이어서: [[Cloudflare R2 연결]]
> 글자 데이터 저장소. Vercel 안에서 추가하면 Atlas 계정이 같이 만들어지고 연결 주소가 환경변수로 자동으로 들어간다.

## 할 일
1. Vercel 내 프로젝트 → 위쪽 **Storage** 탭(또는 대시보드 **Marketplace**) → **MongoDB Atlas** → **Install / Create** 🙋 약관 동의
2. 플랜 **Free (M0)**, Region은 **서울(ap-northeast-2)** 등 사용자와 가까운 곳 → 클러스터 만들기. Vercel 함수 지역(`icn1` 서울)과 맞춘다([[Vercel 가입과 배포]])
3. 만든 DB를 **내 프로젝트에 Connect**. 환경은 Production, Preview, Development 모두 체크
4. 프로젝트 **Settings → Environment Variables** 에 `MONGODB_URI`가 생긴 걸 확인
5. **Deployments → ⋯ → Redeploy**

## 확인
- [ ] `/setup`의 **데이터베이스**가 초록불(실제로 접속(ping)까지 확인한다)

## 알아 둘 것
- 연결할 때 접두사(prefix)를 붙이면 변수 이름이 `STORAGE_MONGODB_URI`처럼 바뀐다. 템플릿의 `lib/env.ts`는 `MONGODB_URI` → `MONGODB_URL` → `*_MONGODB_URI` → mongodb로 시작하는 `DATABASE_URL` 순서로 찾으니 그대로 둬도 된다.
- **연결 시간 초과(timed out)** 가 나면 Atlas 화면 **Network Access**에 `0.0.0.0/0`(모든 곳 허용)이 있는지 확인. Vercel 서버는 IP가 계속 바뀌어서 필요하다. 마켓플레이스 연결이면 보통 자동으로 들어가 있다.
- Atlas 화면은 Vercel Storage 탭에서 **Open in MongoDB Atlas**로 들어갈 수 있다. 데이터는 Atlas › Data Explorer에서 직접 볼 수 있지만, 평소엔 [[admin 페이지]]로 본다.
- 직접 Atlas에 가입해서 연결 주소를 복사해 넣는 방식도 된다(`MONGODB_URI`에 붙여 넣기). 마켓플레이스가 키 복사를 없애 줄 뿐 같은 Atlas다.
- M0는 512MB. 글자만 넣으면 한참 간다. 사진은 R2로.
- **M0는 오래 안 쓰면 자동으로 일시정지(Paused)된다.** 그러면 연결이 시간 초과로 끝나서 환경변수 문제처럼 보인다. Atlas 대시보드에서 **Resume**하면 끝.
- M0에는 자동 백업이 없다. 중요한 데이터가 생기면 가끔 직접 내보내기(mongodump)를 하거나 플랜을 올린다.

## 보안: `0.0.0.0/0`을 열었으면
접속 허용을 전체로 열었으니 **DB 비밀번호와 권한이 유일한 담장**이다.
- DB 사용자 비밀번호는 길고 무작위로. 노출되면 Atlas › Database Access에서 바로 바꾸고 Vercel 환경변수 갱신 → Redeploy.
- 앱이 여러 개면 **앱마다 DB 사용자를 따로** 만들고 그 앱의 DB만 읽고 쓰게 권한을 준다. 한 앱의 키가 새도 다른 앱 데이터는 안전하다.
- 내 PC의 `.env.local`도 같은 키다. PC가 털리면 운영 DB가 열린다는 걸 기억한다.
