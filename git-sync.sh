#!/bin/sh
set -eu

git config --global --add safe.directory /repo

cd /repo

while true; do
  git pull --ff-only origin main || echo "git pull failed, will retry"
  sleep 60
done
