FROM alpine:3.24

ARG APK_VERSION="v3.24"
ARG APK_SOURCE="https://dl-cdn.alpinelinux.org/"

RUN <<EOF
    echo "${APK_SOURCE}${APK_VERSION}/main" > /etc/apk/repositories
    echo "${APK_SOURCE}${APK_VERSION}/community" >> /etc/apk/repositories

    apk update && \
    apk add --update-cache dotnet10-sdk \
            dotnet7-sdk \
            dotnet8-sdk
    rm -rf /var/cache/apk/*
EOF

WORKDIR /project
COPY . .

ENTRYPOINT [ "dotnet" ]
CMD [ "build" ]
