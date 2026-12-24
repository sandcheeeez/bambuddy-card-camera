# The official image with its web interface replaced by the patched build.
ARG UPSTREAM
FROM ${UPSTREAM}
COPY static/ /app/static/
