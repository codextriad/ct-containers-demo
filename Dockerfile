# Codex Triad pilot Hermes image — base pinned to upstream :stable manifest digest
# (nousresearch/hermes-agent v1.0.4, digest verified against the estate monitor 12-15)
FROM nousresearch/hermes-agent@sha256:d4d5a7ccb8970eb225a094b96e310c3ab72f7ce271d79e9c54e91b5e7bf2bd7b

# CT pilot layer: measured config + boot seeder. No secrets baked — ever. (retry: package link now exists)
COPY pilot/config.yaml /opt/ct-pilot/config.yaml
COPY pilot/start.sh /opt/ct-pilot/start.sh
RUN chmod +x /opt/ct-pilot/start.sh

# Gateway API server defaults (key injected at boot from the org secret)
ENV API_SERVER_ENABLED=true \
    API_SERVER_HOST=0.0.0.0 \
    API_SERVER_CORS_ORIGINS='*' \
    HERMES_DASHBOARD=false \
    HERMES_HOME=/data/hermes \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Tinfoil shim routes to the gateway API server port
EXPOSE 8642
