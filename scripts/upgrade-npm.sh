#!/usr/bin/env bash

npm list -g --depth=0

mise install node@latest

node -v

./npm-reinstall.sh

npm list -g --depth=0