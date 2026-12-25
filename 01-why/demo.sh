#!/bin/bash
# 01｜同一支程式，換一個環境就壞：版本、套件都不一樣
. "$(dirname "$0")/../lib.sh"
run python3 --version
run 'python3 -c "import requests; print(requests.__version__)"'
run docker run --rm python:3.8-slim python --version
run docker run --rm python:3.12-slim python --version
run 'docker run --rm python:3.12-slim python -c "import requests"'
