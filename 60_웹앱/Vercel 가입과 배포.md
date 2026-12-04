# Vercel 가입과 배포

> 분류: 웹앱 · 필요한 것: [[GitHub 가입과 템플릿 복사]] · 이어서: [[MongoDB Atlas 연결 (Vercel 마켓플레이스)]]
> GitHub의 코드를 인터넷 주소로 띄운다. 이후 push할 때마다 자동으로 다시 배포된다.

## 할 일
1. https://vercel.com/signup → **Continue with GitHub**. 🙋 GitHub 권한 허용
2. 플랜은 **Hobby**(무료). 돈 받는 서비스면 Pro가 필요하다([[웹앱 구조 한눈에]]).
3. 대시보드 **Add New… → Project**
4. 내 저장소(`my-idea-app`) 옆 **Import**. 저장소가 안 보이면 **Adjust GitHub App Permissions**에서 그 저장소 접근을 허용 🙋
5. Framework는 Next.js로 자동 인식된다. 설정은 그대로 두고 **Deploy**
6. 끝나면 `https://my-idea-app.vercel.app` 같은 주소가 나온다.

## 확인
- [ ] 주소를 열면 "셋팅이 아직 안 됐어요" 안내가 보인다
- [ ] `주소/setup` 에 빨간불 3개(데이터베이스, 파일 저장소, 관리자 비밀번호) → 정상. 이제 하나씩 붙인다

## 알아 둘 것
- **환경변수를 넣거나 바꾸면 Redeploy해야 반영된다.** Deployments → 맨 위 배포의 ⋯ → Redeploy.
- GitHub에 push하면 자동 배포. main이 아닌 브랜치에 push하면 미리보기(Preview) 주소가 따로 생긴다.
- 빌드가 실패하면 Deployments → 실패한 배포 → Build Logs의 빨간 줄을 AI에게 붙여 넣고 물어보면 된다.
- Deploy 버튼(템플릿 README에 있음)을 쓰면 GitHub 복사와 Vercel 배포를 한 번에 할 수 있다. 대신 R2 키와 관리자 비밀번호를 먼저 준비해야 하고, MongoDB는 배포 후 따로 붙인다.
