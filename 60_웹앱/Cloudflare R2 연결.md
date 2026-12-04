# Cloudflare R2 연결

> 분류: 웹앱 · 필요한 것: [[Vercel 가입과 배포]] · 이어서: [[환경변수 관리]]
> 사진·파일 저장소. S3와 호환돼서 코드는 AWS S3 SDK(`@aws-sdk/client-s3`)를 쓴다. 마켓플레이스 연결이 없어 키 4개를 직접 옮겨 적는다.

## 할 일
1. https://dash.cloudflare.com/sign-up 가입 🙋
2. 왼쪽 메뉴 **R2 Object Storage**. 처음이면 결제 수단 등록 후 R2 활성화 🙋 (무료 한도 안이면 0원)
3. **Create bucket** → 이름(영어 소문자, 예: `idea-board`) → **Create bucket**
4. R2 첫 화면 오른쪽 **Account ID** 복사 → `R2_ACCOUNT_ID`
5. **Manage R2 API Tokens**(또는 API → Manage API tokens) → **Create API token**
   - Permissions: **Object Read & Write**
   - Specify bucket: 방금 만든 버킷만
   - **Create API Token** → **Access Key ID**, **Secret Access Key** 복사 🙋 Secret은 이 화면에서만 보인다
6. Vercel **Settings → Environment Variables**에 추가([[환경변수 관리]]의 표) → **Redeploy**

| 이름 | 값 |
|---|---|
| `R2_ACCOUNT_ID` | 4번 |
| `R2_ACCESS_KEY_ID` | 5번 Access Key ID |
| `R2_SECRET_ACCESS_KEY` | 5번 Secret Access Key |
| `R2_BUCKET` | 3번 버킷 이름 |
| `R2_PUBLIC_URL` (선택) | 버킷 Settings → Public access에서 r2.dev 주소나 커스텀 도메인을 켰을 때 그 주소 |

## 확인
- [ ] `/setup`의 **파일 저장소**가 초록불(실제로 버킷 접근까지 확인한다)
- [ ] 홈에서 사진 붙인 아이디어를 올리면 사진이 보인다

## 알아 둘 것
- `R2_PUBLIC_URL`이 없으면 사진은 앱의 `/api/image/...`를 거쳐서 보인다. 버킷을 공개로 안 열어도 되니 처음엔 비워 둔다.
- **403 / Access Denied** → 토큰 권한이 Read만이거나 다른 버킷에 걸려 있음. 토큰을 새로 만든다.
- Secret을 놓쳤으면 그 토큰을 지우고 새로 만들면 된다.
- 업로드는 Vercel 서버를 거치므로 한 번에 **4MB 이하** 이미지(Vercel 요청 크기 한도). 더 큰 파일(영상)은 브라우저에서 R2로 바로 올리는 방식(presigned URL + 버킷 CORS 설정)이 필요하다.
- egress가 무료라 사진·영상이 많이 오가도 전송비가 없다. 이게 Vercel Blob 대신 R2를 쓰는 이유([[웹앱 구조 한눈에]]).
