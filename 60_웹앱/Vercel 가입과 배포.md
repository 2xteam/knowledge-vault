# Vercel 가입과 배포

> 분류: 웹앱 · 필요한 것: [[GitHub 가입과 템플릿 복사]] · 이어서: [[MongoDB Atlas 연결 (Vercel 마켓플레이스)]]
> GitHub의 코드를 인터넷 주소로 띄운다. 이후 push할 때마다 자동으로 다시 배포된다.

## 할 일
1. https://vercel.com/signup → **Continue with GitHub**. 🙋 GitHub 권한 허용
2. 플랜은 **Hobby**(무료). 돈 받는 서비스면 Pro가 필요하다([[웹앱 구조 한눈에]]).
3. 대시보드 **Add New… → Project**
4. 내 저장소(`my-idea-app`) 옆 **Import**. 저장소가 안 보이면 **Adjust GitHub App Permissions**에서 그 저장소 접근을 허용 🙋
5. **Framework Preset이 Next.js인지 확인**(아래 함정) → **Deploy**
6. 끝나면 `https://my-idea-app.vercel.app` 같은 주소가 나온다.

## 확인
- [ ] 주소를 열면 "셋팅이 아직 안 됐어요" 안내가 보인다
- [ ] `주소/setup` 에 빨간불 3개(데이터베이스, 파일 저장소, 관리자 비밀번호) → 정상. 이제 하나씩 붙인다

## 함정: Framework Preset이 Other면 조용히 404
빌드는 성공(Ready)인데 `/`가 404. `내앱.vercel.app`까지 404라 도메인 문제로 착각하기 쉽다. **빈 저장소로 프로젝트를 먼저 만들면** 감지할 게 없어서 Other로 잡힌다.
- 가려내는 법: `public/` 안의 파일(예: `/favicon.ico`)은 200인데 `/`만 404면 이 문제. 도메인 문제면 둘 다 404.
- 해결: 프로젝트 Settings › Build and Deployment에서 Next.js로 바꾸거나, 저장소에 `vercel.json`을 두면 다시 어긋나지 않는다.
  ```json
  { "framework": "nextjs", "regions": ["icn1"] }
  ```
  `regions: icn1`은 서버 함수를 **서울**에서 돌게 한다. 기본값이 미국일 수 있어서, Atlas를 서울에 두고 함수가 미국이면 질문할 때마다 바다를 건넌다. Hobby에서도 된다. webapp-starter에는 이 파일이 들어 있다.

## 알아 둘 것
- **환경변수를 넣거나 바꾸면 Redeploy해야 반영된다.** Deployments → 맨 위 배포의 ⋯ → Redeploy.
- GitHub에 push하면 자동 배포. main이 아닌 브랜치에 push하면 미리보기(Preview) 주소가 따로 생긴다.
- 빌드가 실패하면 Deployments → 실패한 배포 → Build Logs의 빨간 줄을 AI에게 붙여 넣고 물어보면 된다.
- Deploy 버튼(템플릿 README에 있음)을 쓰면 GitHub 복사와 Vercel 배포를 한 번에 할 수 있다. 대신 R2 키와 관리자 비밀번호를 먼저 준비해야 하고, MongoDB는 배포 후 따로 붙인다.
