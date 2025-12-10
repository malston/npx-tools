#!/usr/bin/env bash

npm list -g --depth=0

# My essential global npm packages
npm install -g \
  npm@latest \
  typescript \
  ts-node \
  nodemon \
  create-react-app \
  create-next-app \
  @angular/cli \
  eslint \
  prettier \
  serve \
  http-server \
  @anthropic-ai/claude-code \
  @google/gemini-cli \
  vercel

npm list -g --depth=0