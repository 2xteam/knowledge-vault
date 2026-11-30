# 07 토큰 아끼기 - 로컬 AI와 Gemini

유료 AI는 읽는 만큼 한도를 쓴다. 유튜브 자막 하나 ≈ 7,000토큰, 요약본 ≈ 500토큰. 긴 글은 무료 AI가 먼저 줄이고, 판단은 유료 AI가.

## 역할
| 누구 | 비용 | 맡기는 일 |
|---|---|---|
| 클로드(유료) | 5시간 한도 | 판단, 최종 정리, 코딩 |
| Gemini API | 무료 키 | 긴 글 1차 요약 (붐비면 막힘) |
| 로컬 모델(Ollama) | 공짜·무제한 | Gemini가 막힐 때 요약. 느리고 숫자 실수 있음 |

순서: Gemini → 막히면 로컬 → 둘 다 안 되면 클로드. 스크립트가 자동으로 넘어가게.

## 할 일
1. Gemini 키: https://aistudio.google.com › Get API key 🙋 → 키체인에 저장(04 문서 참고).
2. 로컬 모델(Ollama):
   - Mac: `brew install ollama && brew services start ollama`
   - 윈도우: https://ollama.com 설치 파일 (설치하면 자동 시작)
   - 그다음 `ollama pull qwen3.5:9b` (메모리 16GB 기준 9b 정도가 한계. 윈도우에 그래픽카드가 있으면 더 빠르다)
3. `scripts/yt-summarize.sh` 를 봇 폴더에 복사하고, 키체인 이름을 자기 것으로 바꾼다(Mac용. 윈도우는 AI에게 PowerShell로 바꿔 달라고 한다).

## 주의
- 로컬 모델이 세금 공제 숫자를 다른 기준으로 바꿔 쓴 적이 있다 → **최종 브리핑의 숫자는 원문에서 다시 확인**하라고 지시서에 적는다.
- 무료 모델 이름·한도는 자주 바뀐다. 막히면 AI Studio에서 지금 쓸 수 있는 모델을 확인.
