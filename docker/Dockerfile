# Build from the top directory of the repository:
#   docker build -f docker/Dockerfile -t annot_utils .
FROM python:3.12-slim

# bgzip and tabix
RUN apt-get update && \
    apt-get install -y --no-install-recommends tabix && \
    rm -rf /var/lib/apt/lists/*

COPY . /annot_utils
RUN pip install --no-cache-dir /annot_utils && \
    rm -rf /annot_utils
