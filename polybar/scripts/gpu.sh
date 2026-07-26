#!/usr/bin/env bash
# Polls NVIDIA GPU utilization + temp. Degrades gracefully when the dGPU
# is powered off (Optimus laptops park it until something needs it) or
# nvidia-smi isn't installed at all.

if ! command -v nvidia-smi >/dev/null 2>&1; then
  echo "n/a"
  exit 0
fi

while true; do
  if reading=$(nvidia-smi --query-gpu=utilization.gpu,temperature.gpu \
    --format=csv,noheader,nounits 2>/dev/null); then
    util="${reading%%,*}"
    temp="${reading##*, }"
    printf '%s%%  %s°C\n' "${util// /}" "${temp// /}"
  else
    echo "off"
  fi

  sleep 2
done
