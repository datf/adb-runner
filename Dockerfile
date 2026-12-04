FROM docker.io/alpine:3.25.0

LABEL org.opencontainers.image.source=https://github.com/datf/adb-runner
LABEL org.opencontainers.image.description="Runner for adb"

# renovate: datasource=apk packageName=android-tools-adb versioning=loose
ENV ADB_APK_VERSION="37.0.0_p1-r0"

RUN apk add --update --no-cache \
    android-tools-adb=$ADB_APK_VERSION

WORKDIR /app

ENTRYPOINT ["sh"]
