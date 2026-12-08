#!/usr/bin/env bash
set -euo pipefail
commit="${1:?Expected reviewed commit SHA}"
[[ "$commit" =~ ^[0-9a-f]{40}$ ]] || { echo 'Invalid commit'; exit 1; }
cd /home/ubuntu/student-app
git diff --quiet && git diff --cached --quiet || { echo 'Working tree not clean'; exit 1; }
git fetch origin main
git merge-base --is-ancestor "$commit" origin/main || { echo 'Commit not on origin/main'; exit 1; }
previous=$(git rev-parse HEAD)
git checkout --detach "$commit"
if ! node --test test.cjs; then git checkout --detach "$previous"; exit 1; fi
pm2 restart student-app --update-env
if ! curl --fail --silent --retry 3 --retry-delay 2 http://127.0.0.1:3000/health; then
 git checkout --detach "$previous"
 pm2 restart student-app --update-env
 exit 1
fi
