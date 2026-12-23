#!/bin/bash

# Script for building the wiki repo locally for testing feature branches and
# the like.  Can be run from any directory in the wiki repo.

# Run in correct dir
DIR=`dirname $0`/../
cd $DIR

# Enable venv (recreate it if missing or built with a different python)
PYTHON=$(command -v python3.14 || command -v python3.13) || {
    echo "Python 3.13 or newer is required" >&2
    exit 1
}
if [ ! -x "venv/bin/$(basename "$PYTHON")" ]; then
    rm -rf venv
    "$PYTHON" -m venv venv
fi
source venv/bin/activate

# Update packages
pip install -r requirements.txt

# Build docs
SPHINXOPTS="-W" make -e html

# Disable venv
deactivate
