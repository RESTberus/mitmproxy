ARG MITM_VERSION=12.2.3
FROM mitmproxy/mitmproxy:${MITM_VERSION}

# install dependencies
RUN --mount=type=bind,source=requirements.txt,target=requirements.txt \
    pip install --no-cache-dir -r requirements.txt

# runs as a non-root user
USER mitmproxy
