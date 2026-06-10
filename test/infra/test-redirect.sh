#!/bin/bash
set -uC

main() {
  echo "========== START $(basename ${BASH_SOURCE[0]}) =========="

  type curl &>/dev/null || {
    echo "❌ Command curl is not found" >&2
    return 1
  }

  ok=0
  ng=0

  if assert_status 'https://trueteck.net' 200; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  sleep 1
  if assert_redirect 'http://trueteck.net' 'https://trueteck.net'; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  sleep 1
  if assert_redirect 'https://www.trueteck.net' 'https://trueteck.net'; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  sleep 1
  if assert_redirect 'http://www.trueteck.net' 'https://trueteck.net'; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  sleep 1
  if assert_redirect 'http://trueteck-net.pages.dev' 'https://trueteck.net'; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  sleep 1
  if assert_redirect 'https://trueteck-net.pages.dev' 'https://trueteck.net'; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  sleep 1
  if assert_redirect 'http://trueteck-net.pages.dev/index.html?key=value' 'https://trueteck.net/index.html?key=value'; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  sleep 1
  if assert_redirect 'https://trueteck-net.pages.dev/index.html?key=value' 'https://trueteck.net/index.html?key=value'; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  sleep 1
  if assert_redirect 'http://preview.trueteck-net.pages.dev' 'https://preview.trueteck-net.pages.dev'; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  sleep 1
  if assert_cloudflare_access 'https://preview.trueteck-net.pages.dev'; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  sleep 1
  if assert_redirect 'http://preview.trueteck-net.pages.dev/index.html?key=value' 'https://preview.trueteck-net.pages.dev/index.html?key=value'; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  sleep 1
  if assert_cloudflare_access 'https://preview.trueteck-net.pages.dev/index.html?key=value'; then
    ((ok++))
  else
    ((ng++))
  fi
  echo "$ok passed, $ng failed"

  echo "========== FINISH =========="

  [ $ng -ne 0 ] && return 1
}

assert_status() {
  local readonly url="$1"
  local readonly status="$2"

  local readonly response=$(curl -sI "$url")
  local readonly actual_status=$(echo "$response" | sed -E -e '1!d' -e "s/^HTTP\/[^ ]+ ([0-9]+).*/\1/")

  [ "$actual_status" == "$status" ] || {
    echo "❌ HTTP status is not $status, got $actual_status"
    return 1
  }
}

assert_redirect() {
  local readonly url="$1"
  local readonly to="$2"

  local readonly response=$(curl -sI "$url")

  assert_status "$url" 301 || return 1

  location=$(echo "$response" | grep -i '^location: ' | tr -d '\r\n' | sed -E -e 's/^[Ll]ocation: //' -e 's/\/?[ \t\n]*$//')

  [ "$location" == "$to" ] || {
    echo "❌ Location is not \`$to\`, got \`$location\`"
    return 1
  }
}

assert_cloudflare_access() {
  local readonly url="$1"

  curl -sI "$url" | grep -qE '^location: https://trueteck.cloudflareaccess.com' || {
    echo "❌ URL \`$url\` is not protected by Cloudflare Access"
    return 1
  }
}

[ "${BASH_SOURCE[0]}" == "$0" ] && main
