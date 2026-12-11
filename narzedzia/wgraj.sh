#!/usr/bin/env bash
# Uruchamia workflow wgranie.yml dla commitu $1 i czeka na jego koniec; kod różny od 0, gdy przebieg nie przeszedł.
set -euo pipefail
commit="$1"
gh workflow run wgranie.yml -f "commit=$commit"
sleep 5
id=$(gh run list --workflow wgranie.yml --limit 1 --json databaseId --jq '.[0].databaseId')
gh run watch "$id" --exit-status
