#!/bin/zsh
# 자막 텍스트 1차 요약: <폴더>/*.txt → <id>.sum.txt
# 1순위 Gemini API(무료 키, 키체인 gemini-api-key), 막히면(503 등) 재시도 후 로컬 ollama qwen3.5:9b.
# 각 .sum.txt 둘째 줄에 "[요약: <모델>]" 표시. 사용: yt-summarize.sh <폴더>
set -u
DIR=$1
GKEY=$(security find-generic-password -a mybot -s gemini-api-key -w 2>/dev/null || true)
GMODELS=(${=YT_GEMINI_MODELS:-gemini-3.8-flash gemini-flash-latest})
LMODEL=${YT_MODEL:-qwen3.5:9b}
mkprompt() { python3 - "$1" <<'PY'
import sys; t=open(sys.argv[1]).read(); meta,body=(t.split('\n',1)+[''])[:2]
print(f"다음은 부동산·경제 유튜브 영상 자막이야 (자동 자막이라 오타 있을 수 있음). 영상 정보: {meta}\n\n한국어로 요약해줘. 형식:\n- 핵심 주장 3~5개 (근거 숫자 포함, 누가 한 말인지: 진행자/게스트/인용 기사)\n- 앞으로의 전망(출연자 의견)\n- 주식·금리·환율 관련 언급(없으면 '없음')\n사연·광고·잡담은 빼고, 자막에 없는 내용은 지어내지 마. 세금 숫자·연도는 자막에서 말한 그대로.\n\n자막:\n{body[:80000]}")
PY
}
gemini() { # $1 prompt file → stdout text, exit!=0 on failure
  [[ -z $GKEY || -n ${GDOWN:-} ]] && return 1
  local body=$(python3 -c 'import json,sys;print(json.dumps({"contents":[{"parts":[{"text":open(sys.argv[1]).read()}]}],"generationConfig":{"temperature":0.2}}))' $1)
  for m in $GMODELS; do for try in 1 2; do
    local r txt
    r=$(print -r -- "$body" | curl -s -m 120 -H "x-goog-api-key: $GKEY" -H "Content-Type: application/json" "https://generativelanguage.googleapis.com/v1beta/models/$m:generateContent" -d @-)
    txt=$(print -r -- "$r" | python3 -c 'import json,sys
try: d=json.load(sys.stdin); print(d["candidates"][0]["content"]["parts"][-1]["text"])
except Exception: sys.exit(1)') && [[ -n $txt ]] && { print "[요약: $m]"; print -r -- "$txt"; return 0 }
    sleep $((try*15))
  done; done
  GDOWN=1   # 이번 실행에선 Gemini 포기, 나머지는 바로 로컬로
  return 1
}
localsum() {
  curl -s -m 5 http://127.0.0.1:11434/api/tags >/dev/null || return 2
  python3 -c 'import json,sys;print(json.dumps({"model":sys.argv[2],"prompt":open(sys.argv[1]).read(),"stream":False,"think":False,"options":{"num_ctx":32768,"temperature":0.2}}))' $1 $LMODEL \
   | curl -s -m 600 http://127.0.0.1:11434/api/generate -d @- | python3 -c 'import json,sys;print("[요약: '$LMODEL']");print(json.load(sys.stdin)["response"])'
}
for f in $DIR/*.txt(N); do
  [[ $f == *.sum.txt || $f == *.prompt.txt ]] && continue
  out=${f%.txt}.sum.txt; [[ -s $out ]] && continue
  pf=${f%.txt}.prompt.txt; mkprompt $f > $pf
  { head -1 $f; gemini $pf || localsum $pf || print "[요약 실패: Gemini·로컬 모두 안 됨]"; } > $out
  rm -f $pf
  print "SUM $out $(sed -n 2p $out)"
done
