#!/usr/bin/env bash

# Before upgrading Node, save your global packages
npm list -g --depth=0 --json | jq -r '.dependencies | keys[]' > global-packages.txt

# After upgrading Node, reinstall everything
cat global-packages.txt | xargs npm install -g

rm global-packages.txt