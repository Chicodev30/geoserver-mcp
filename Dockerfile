# Builds the GeoServer MCP server from this repository's source.
FROM python:3.10-slim

ENV VIRTUAL_ENV=/opt/venv \
    PYTHONUNBUFFERED=1
RUN python -m venv $VIRTUAL_ENV
ENV PATH="$VIRTUAL_ENV/bin:$PATH"

WORKDIR /app
COPY pyproject.toml README.md LICENSE ./
COPY src ./src
RUN pip install --no-cache-dir .

# Connection settings come from environment variables:
#   GEOSERVER_URL, GEOSERVER_USER, GEOSERVER_PASSWORD (optional: GEOSERVER_STORAGE_PATH)
# e.g. docker run -i --rm -e GEOSERVER_URL=... -e GEOSERVER_USER=... -e GEOSERVER_PASSWORD=... geoserver-mcp
# Extra CLI flags (e.g. --debug) can be appended after the image name.
ENTRYPOINT ["geoserver-mcp"]
