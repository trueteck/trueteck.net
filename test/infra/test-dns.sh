#!/bin/bash
set -uC

readonly MIN_DIG_VER='9.16.0'

main() {
  echo "========== START $(basename ${BASH_SOURCE[0]}) =========="

  type dig &>/dev/null || {
    echo "❌ Command dig is not found" >&2
    return 1
  }

  current_ver=$(dig -v 2>&1 | grep -oE '[0-9]+\.[0-9]+\.[0-9]+')
  printf '%s\n' $MIN_DIG_VER $current_ver | sort -VC || {
    echo "❌ Command dig must be >= $MIN_DIG_VER, but is $current_ver" >&2
    return 1
  }

  local result=0

  if dig @1.1.1.1 "trueteck.net" HTTPS +short 2>/dev/null | grep -qiE "\bh3\b"; then
    echo "✅ OK"
  else
    echo "❌ NG"
    result=1
  fi

  echo "========== FINISH =========="
  return $result
}

[ "${BASH_SOURCE[0]}" == "$0" ] && main
