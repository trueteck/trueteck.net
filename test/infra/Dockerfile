FROM ubuntu:latest

RUN apt-get update -qq \
    && apt-get install -y -qq --no-install-recommends ca-certificates curl dnsutils \
    && apt-get clean -qq \
    && rm -rf /var/lib/apt/lists/*
