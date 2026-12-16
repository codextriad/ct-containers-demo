#!/bin/sh
# CT pilot boot: seed the measured config into HERMES_HOME (writable tmpfs),
# then hand off to the base image's entrypoint in gateway-run mode.
set -eu
HERMES_HOME="${HERMES_HOME:-/root/.hermes}"
mkdir -p "$HERMES_HOME"
if [ ! -f "$HERMES_HOME/config.yaml" ]; then
  cp /opt/ct-pilot/config.yaml "$HERMES_HOME/config.yaml"
fi
exec /opt/hermes/docker/entrypoint-dispatch.sh gateway run
