#!/bin/bash
set -e
make
./nuvem-dsl "${1:-exemplo.dsl}"

python3 -m venv .venv
source .venv/bin/activate
pip install wordcloud
python3 generated_wordcloud.py
