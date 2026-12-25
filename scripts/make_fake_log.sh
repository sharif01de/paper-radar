#!/usr/bin/env bash
for i in $(seq 1 500); do
  lvl=$(shuf -n1 -e INFO INFO INFO WARN ERROR)
  ep=$(shuf -n1 -e /search /summarize /health)
  ms=$((RANDOM % 900 + 20))
  printf "2026-12-11T10:%02d:00 %s %s %sms\n" $((i % 60)) "$lvl" "$ep" "$ms"
done
