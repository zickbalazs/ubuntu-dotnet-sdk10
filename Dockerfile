FROM ubuntu:24.04

RUN apt-get update && \
    apt-get install -y --no-install-recommends dotnet-sdk-10.0 && \
    apt-get clean && \
    apt-get autoremove

ENTRYPOINT [ "dotnet" ]
