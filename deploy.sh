#!/bin/bash
set -e
fvm flutter build web --release --base-href "/samy_portfolio/"
rm -rf docs && mkdir docs && cp -r build/web/. docs/ && touch docs/.nojekyll
git add .
git commit -m "${1:-Update site}"
git push
echo "✅ Deployed!"