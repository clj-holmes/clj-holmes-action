# clj-holmes v1.4.3 (clj-holmes/clj-holmes@ddb95a9, built 2022-10-24)
FROM ghcr.io/clj-holmes/clj-holmes:main@sha256:5b0a8f133603cba891ca38d0ebe6f149ae0dcc89a01499af2027da88946f8887

COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/bin/bash", "/entrypoint.sh"]
