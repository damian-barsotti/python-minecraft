#!/bin/bash

DIRNAME="${0%/*}"

RUN="$DIRNAME/run.sh"

"$RUN" code-server --list-extensions | grep -q ms-python.python \
|| "$RUN" code-server --install-extension ms-python.python

echo
echo "Open http://localhost:8080 in a web browser."
echo "Press Ctrl+C here to stop the web ide."
echo

"$RUN" code-server --bind-addr 0.0.0.0:8080 --auth none \
    --disable-telemetry --disable-update-check "$@" .
