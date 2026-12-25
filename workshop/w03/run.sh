#!/bin/bash
# Workshop 03｜課程規定用 Python 3.12，可是印出來的版本不對
IMG=python:latest
docker pull -q $IMG >/dev/null
docker run --rm $IMG python --version
