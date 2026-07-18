# NOTE: Replace the digest below with the real one before submitting.
# Get it with:
#   docker pull python:3.11-slim-bookworm
#   docker inspect --format='{{index .RepoDigests 0}}' python:3.11-slim-bookworm
FROM python:3.11-slim-bookworm@sha256:b18992999dbe963a45a8a4da40ac2b1975be1a776d939d098c647482bcad5cba

RUN pip install --no-cache-dir \
    pytest==8.3.3 \
    pytest-json-ctrf==0.3.3
COPY access.log /app/access.log
WORKDIR /app
