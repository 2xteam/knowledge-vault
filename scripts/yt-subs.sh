#!/bin/zsh
# 유튜브 채널 최근 공개 영상 중 아직 안 본 것의 한국어 자막을 텍스트로 뽑는다.
# 사용: yt-subs.sh <출력폴더> <채널URL>...   (본 영상 ID는 memory/yt-seen.txt)
# 출력: <출력폴더>/<id>.txt (첫 줄: 채널|제목|업로드일|URL), 마지막에 새 파일 목록
set -u
OUT=$1; shift
SEEN=${YT_SEEN:-$HOME/ai-bot/memory/yt-seen.txt}
touch $SEEN; mkdir -p $OUT
MIN_DATE=${YT_MIN_DATE:-$(date -v-3d +%Y%m%d)}   # 이 날짜 이전 영상은 건너뜀
YT=(uvx yt-dlp --js-runtimes node --add-headers "Accept-Language:ko-KR" --no-warnings)
for CH in "$@"; do
  for line in ${(f)"$(${YT[@]} --flat-playlist --playlist-end 20 --print '%(id)s|%(availability)s' "$CH" 2>/dev/null)"}; do
    id=${line%%|*}; av=${line#*|}
    [[ $av == subscriber_only || $av == premium_only ]] && continue
    grep -qx "$id" $SEEN && continue
    meta=$(${YT[@]} --skip-download --write-auto-subs --write-subs --sub-langs ko --sub-format vtt \
      --match-filters "upload_date>=$MIN_DATE" --print '%(channel)s|%(title)s|%(upload_date)s|%(webpage_url)s|%(availability)s' --no-simulate \
      -o "$OUT/%(id)s.%(ext)s" "https://www.youtube.com/watch?v=$id" 2>/dev/null)
    if [[ -f $OUT/$id.ko.vtt ]]; then
      { print -r -- "$meta"; grep -vE '^$|-->|WEBVTT|Kind:|Language:' $OUT/$id.ko.vtt | sed 's/<[^>]*>//g' | awk '!s[$0]++' | tr '\n' ' '; } > $OUT/$id.txt
      rm -f $OUT/$id.ko.vtt
      print "NEW $OUT/$id.txt  $meta"
    else
      [[ -z $meta ]] && { print "OLD $id (MIN_DATE 이전, 건너뜀)"; continue; }
      print "SKIP $id (자막 없음/회원 전용) $meta"
    fi
    print $id >> $SEEN
  done
done
