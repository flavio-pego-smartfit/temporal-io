FROM ruby:3.2-alpine@sha256:a6185a15e53401ebb608bea101ea65f47cf086aa6296f0d52f4a21130f389cff

RUN apk add --no-cache build-base git #rust

WORKDIR /app

ENV BUNDLE_JOBS=4 \
    BUNDLE_RETRY=3 \
    BUNDLE_PATH=/usr/local/bundle
