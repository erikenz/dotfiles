# ps3-common.sh — shared helpers for the PS3/PS2 console upload scripts.
# Source it with:  . "$(dirname "$(readlink -f "$0")")/ps3-common.sh"
# shellcheck shell=bash

# Console host (webMAN FTP/HTTP).
# Resolution order: $PS3_HOST env override > KEY=value block in the Notes of the
# Bitwarden item "home-infra" (fetched via rbw). The IP is intentionally not
# stored in this repo.
_rb_vault_note() {
  rbw get --raw home-infra 2>/dev/null | jq -r '.data.notes // .notes // empty'
}
ps3_require_host() {
  if [[ -z "${PS3_HOST:-}" ]]; then
    PS3_HOST="$(_rb_vault_note | awk -F= '/^[[:space:]]*PS3_HOST=/{sub(/^[^=]*=/,""); gsub(/[[:space:]]/,""); print; exit}')"
  fi
  if [[ -z "${PS3_HOST:-}" ]]; then
    echo "ps3: no console host — export PS3_HOST=<ip>, or add a PS3_HOST= line to the Notes of" >&2
    echo "ps3: the Bitwarden item 'home-infra' (requires an unlocked rbw-agent: 'rbw unlock')" >&2
    return 1
  fi
  return 0
}

# LFTP wrapper: webMAN's FTP server rejects TLS negotiation
ps3_lftp() {
  lftp -u anonymous,anonymous "$PS3_HOST" -e "set ftp:ssl-allow no; $*; bye"
}

# Probe that the FTP port is answering (webMAN occasionally wedges)
ps3_ftp_alive() {
  timeout 8 bash -c "exec 3<>/dev/tcp/$PS3_HOST/21; head -1 <&3" >/dev/null 2>&1
}

# "123.4 GB free" line reported by webMAN's HTTP root, or empty on failure
ps3_free_line() {
  curl -s -m 15 "http://$PS3_HOST/dev_hdd0/" | grep -oE '[0-9,.]+ [KMGT]?B free' | head -n1
}

# Free space in bytes, or empty if the line could not be parsed
ps3_free_bytes() {
  local line mult
  line=$(ps3_free_line)
  [[ -n "$line" ]] || return 0
  local num unit
  num=${line%% *}
  unit=${line#* }
  num=${num//,/}
  case "$unit" in
    KB) mult=1024 ;;
    MB) mult=1048576 ;;
    GB) mult=1073741824 ;;
    TB) mult=1099511627776 ;;
    *) mult=1 ;;
  esac
  awk -v n="$num" -v m="$mult" 'BEGIN { printf "%.0f", n * m }'
}

# Human-readable bytes -> GiB with one decimal
ps3_gib() {
  awk -v b="$1" 'BEGIN { printf "%.1f", b / 1073741824 }'
}

# Ask webMAN to refresh its game list
ps3_refresh() {
  curl -s -m 15 "http://$PS3_HOST/refresh.ps3" -o /dev/null
}

# Verify an uploaded file's remote size matches the local one.
# Usage: ps3_verify_upload <local_file> <remote_dir> <remote_name>
# Prints the remote size on success, or nothing on failure.
ps3_verify_upload() {
  local local_bytes=$1 remote_dir=$2 remote_name=$3 line remote_bytes
  line=$(ps3_lftp "ls $remote_dir" 2>/dev/null | grep -F -- "$remote_name" | head -n1)
  remote_bytes=$(echo "$line" | awk '{for(i=1;i<=NF;i++) if($i ~ /^[0-9]+$/) {print $i; exit}}')
  [[ -n "$remote_bytes" && "$remote_bytes" == "$local_bytes" ]] && echo "$remote_bytes"
  return 0
}

# Tell the console to unzip /dev_hdd0/GAMES/<id>.zip and return the stat of the
# extracted folder as "bytes files" (or nothing on failure).
# Usage: ps3_console_unzip_verify <title_id> <local_bytes> <local_files>
ps3_console_unzip_verify() {
  local tid=$1 local_bytes=$2 local_files=$3
  curl -s -m 1800 "http://$PS3_HOST/unzip.ps3/dev_hdd0/GAMES/$tid.zip" -o /dev/null
  sleep 2
  local stat rbytes=0 rfiles=0
  stat=$(curl -s -m 30 "http://$PS3_HOST/stat.ps3/dev_hdd0/GAMES/$tid")
  rbytes=$(echo "$stat" | grep -oE '\([0-9,]+ bytes\)' | head -n1 | tr -dc '0-9')
  rfiles=$(echo "$stat" | grep -oE 'File\(s\): *[0-9,]+' | head -n1 | tr -dc '0-9')
  rbytes=${rbytes:-0}
  rfiles=${rfiles:-0}
  if [[ "$rbytes" == "$local_bytes" && "$rfiles" == "$local_files" ]]; then
    return 0
  fi
  echo "verification: local $local_bytes bytes / $local_files files vs console $rbytes bytes / $rfiles files" >&2
  return 1
}
