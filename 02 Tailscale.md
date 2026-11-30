# 02 Tailscale

목표: 폰·회사 PC·집 서버 PC를 "내 기기끼리만 통하는 사설망"으로 묶는다. 공유기 포트 열기가 필요 없다.

## 할 일
1. https://tailscale.com 에서 서버 PC용 앱 설치(Mac: App Store 또는 `brew install --cask tailscale`, 윈도우: 설치 파일). 🙋 로그인(구글 계정 등)
2. 폰(iOS/Android), 회사 PC에도 설치하고 **같은 계정**으로 로그인.
3. 관리 페이지(login.tailscale.com › Machines)에서 기기마다 `100.x.x.x` 주소 확인. 서버 PC 주소를 메모(문서에는 쓰지 말 것).
4. 서버 PC 항목 메뉴에서 **Disable key expiry** 켜기 → 몇 달 뒤 갑자기 끊기지 않는다.

## 확인
- [ ] 폰 와이파이를 끄고(LTE) Tailscale 켠 상태에서 서버 PC 주소로 접속이 된다(다음 문서의 RustDesk로 확인)

## 겪은 일
- 서버 PC를 다시 등록하면 주소가 바뀐다. 다른 기기가 예전 주소를 들고 있으면 그 기기에서 Tailscale을 껐다 켜면(down/up) 갱신된다.
