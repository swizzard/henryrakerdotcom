#! /usr/bin/env bash

for i in $(ls dev); do
  case "${i##*.}" in
    css)
      node_modules/postcss-cli/bin/postcss dev/style.css -u autoprefixer -o deploy/style.css
      ;;
    *)
      cp dev/$i deploy/$i
      ;;
  esac
done
netlify deploy --dir=deploy
