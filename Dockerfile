FROM proxysql/proxysql:3.0.13

ARG PROXYSQL_VERSION=4.0.13
ARG TARGETARCH

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl \
    && curl -fsSL \
        "https://github.com/sysown/proxysql/releases/download/v${PROXYSQL_VERSION}/proxysql_${PROXYSQL_VERSION}-debian13_${TARGETARCH}.deb" \
        -o /tmp/proxysql.deb \
    && apt-get install -y /tmp/proxysql.deb \
    && rm -f /tmp/proxysql.deb \
    && rm -rf /var/lib/apt/lists/*
